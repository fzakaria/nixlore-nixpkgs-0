From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] starfox64recomp: init at 1.0.3
Date: Wed, 31 Dec 2025 20:51:48 +0000
Message-ID: <474000.rc2655879041@nixpkgs.nixlore.dev>
In-Reply-To: <474000.patch.6b2f6221e7ec@nixpkgs.nixlore.dev>
References: <474000@nixpkgs.nixlore.dev> <474000.patch.6b2f6221e7ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474000#discussion_r2655879041
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/sm64tools/package.nix b/pkgs/by-name/sm/sm64tools/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Collection of tools for Super Mario 64 ROM hacking";
> +    homepage = "https://github.com/queueRAM/sm64tools";
> +    license = with lib.licenses; [
> +      mit
> +      unfree # reverse engineering

Where did you find information about this? Reverse engineering is fine by itself, only using decompiled code is problematic. This seems like a collection of tools that were written independently.

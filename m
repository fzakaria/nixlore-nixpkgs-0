From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] starfox64recomp: init at 1.0.3
Date: Wed, 31 Dec 2025 23:32:29 +0000
Message-ID: <474000.rc2655981578@nixpkgs.nixlore.dev>
In-Reply-To: <474000.rc2655879041@nixpkgs.nixlore.dev>
References: <474000@nixpkgs.nixlore.dev> <474000.rc2655879041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474000#discussion_r2655981578
X-GitHub-Login: qubitnano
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

I've been cautious when packaging several of these N64 tools and projects when it comes to distributing binaries on hydra, but I removed unfree as it's probably fine.

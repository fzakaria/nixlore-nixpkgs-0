From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrb-338: init at 2026.1204.1105
Date: Mon, 07 Dec 2026 22:22:57 +0000
Message-ID: <593842.rc4832922303@nixpkgs.nixlore.dev>
In-Reply-To: <593842.patch.8b10d57db780@nixpkgs.nixlore.dev>
References: <593842@nixpkgs.nixlore.dev> <593842.patch.8b10d57db780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593842#discussion_r4832922303
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openrb-338/package.nix b/pkgs/by-name/op/openrb-338/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +  meta = {
> +    description = "ReBirth RB-338 reimplementation";
> +    homepage = "https://github.com/pingw33n/OpenRB-338";
> +    changelog = "https://github.com/pingw33n/OpenRB-338/releases/tag/${finalAttrs.src.tag}";
> +    license = with lib.licenses; [
> +      gpl3Only
> +      ofl
> +      unfreeRedistributable

Are they all legally redistributable though?

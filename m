From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openroad: 26Q2 -> 26Q3
Date: Mon, 17 Aug 2026 19:37:18 +0000
Message-ID: <551828.rc3798262637@nixpkgs.nixlore.dev>
In-Reply-To: <551828.rc3798235901@nixpkgs.nixlore.dev>
References: <551828@nixpkgs.nixlore.dev> <551828.rc3798235901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551828#discussion_r3798262637
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openroad/package.nix b/pkgs/by-name/op/openroad/package.nix
> @@ -175,13 +192,18 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    meta = {
>      description = "OpenROAD's unified application implementing an RTL-to-GDS flow";
>      homepage = "https://theopenroadproject.org";
>      license = lib.licenses.bsd3;
>      mainProgram = "openroad";
>      maintainers = with lib.maintainers; [
>        hzeller
> +      gonsolo

I removed myself.

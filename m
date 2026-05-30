From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] minizip-ng{-compat}: split compat, fixup cmake options, 4.1.0 -> 4.2.1, strictDeps, add kuflierl as maintainer
Date: Sat, 30 May 2026 17:52:34 +0000
Message-ID: <506086.rc3329094475@nixpkgs.nixlore.dev>
In-Reply-To: <506086.patch.edcd4f4efbd6@nixpkgs.nixlore.dev>
References: <506086@nixpkgs.nixlore.dev> <506086.patch.edcd4f4efbd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506086#discussion_r3329094475
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minizip-ng/package.nix b/pkgs/by-name/mi/minizip-ng/package.nix
> @@ -52,28 +54,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +
>    meta = {
>      description = "Fork of the popular zip manipulation library found in the zlib distribution";
>      homepage = "https://github.com/zlib-ng/minizip-ng";
>      license = lib.licenses.zlib;
>      maintainers = with lib.maintainers; [
>        ris
> +      kuflierl

> add kuflierl as maintainer

may justify a separate commit

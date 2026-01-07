From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua5_5: update tests
Date: Wed, 07 Jan 2026 22:00:49 +0000
Message-ID: <477873.rc2670207614@nixpkgs.nixlore.dev>
In-Reply-To: <477873.rc2670156509@nixpkgs.nixlore.dev>
References: <477873@nixpkgs.nixlore.dev> <477873.rc2670156509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477873#discussion_r2670207614
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sile/package.nix b/pkgs/by-name/si/sile/package.nix
> @@ -142,7 +142,7 @@ stdenv.mkDerivation (finalAttrs: {
>        "ldoc"
>        # NOTE: Add lua packages here, to change the luaEnv also read by `flake.nix`
>      ]
> -    ++ lib.optionals (lib.versionOlder lua.luaversion "5.2") [
> +    ++ lib.optionals (lib.versionOlder lua.luaversion "5.2" && lib.version) [

Wasn't supposed to edit that file in this PR.

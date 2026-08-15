From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libdjinterop: 0.26.1 -> 0.27.1
Date: Sat, 15 Aug 2026 15:34:59 +0000
Message-ID: <536693.rc3789661661@nixpkgs.nixlore.dev>
In-Reply-To: <536693.patch.c8d6e7790c69@nixpkgs.nixlore.dev>
References: <536693@nixpkgs.nixlore.dev> <536693.patch.c8d6e7790c69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536693#discussion_r3789661661
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mixxx/package.nix b/pkgs/by-name/mi/mixxx/package.nix
> @@ -63,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
>    # Should be removed when bumping to 2.6.x
>    postPatch = ''
>      substituteInPlace CMakeLists.txt \
> -      --replace-warn "LIBDJINTEROP_VERSION 0.24.3" "LIBDJINTEROP_VERSION 0.26.1"
> +      --replace-warn "LIBDJINTEROP_VERSION 0.24.3" "LIBDJINTEROP_VERSION 0.27.1"

```suggestion
      --replace-warn "LIBDJINTEROP_VERSION 0.24.3" "LIBDJINTEROP_VERSION ${libdjinterop.version}"
```

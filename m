From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skia: 144-unstable-2025-12-02 -> 148-unstable-2026-06-23, ladybird: 0-unstable-2026-06-05 -> 0-unstable-2026-07-06
Date: Sun, 23 Aug 2026 19:10:28 +0000
Message-ID: <539002.rc3839352132@nixpkgs.nixlore.dev>
In-Reply-To: <539002.patch.2006972d1a2e@nixpkgs.nixlore.dev>
References: <539002@nixpkgs.nixlore.dev> <539002.patch.2006972d1a2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539002#discussion_r3839352132
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/ladybird/package.nix b/pkgs/by-name/la/ladybird/package.nix
> @@ -159,6 +212,8 @@ stdenv.mkDerivation (finalAttrs: {
>      # Ladybird requires icu 78, but without this flag the default icu
>      # from other dependencies gets picked up instead.
>      (lib.cmakeFeature "ICU_ROOT" (toString icu78.dev))
> +    # WUFFS_INCLUDE_DIR is set from preConfigure via cmakeFlagsArray so it can
> +    # point at the absolute path of the vendored wuffs 0.3.4 header directory.

```suggestion
```

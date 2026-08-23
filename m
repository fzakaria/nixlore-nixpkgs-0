From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skia: 144-unstable-2025-12-02 -> 148-unstable-2026-06-23, ladybird: 0-unstable-2026-06-05 -> 0-unstable-2026-07-06
Date: Sun, 23 Aug 2026 19:10:07 +0000
Message-ID: <539002.rc3839351448@nixpkgs.nixlore.dev>
In-Reply-To: <539002.patch.2006972d1a2e@nixpkgs.nixlore.dev>
References: <539002@nixpkgs.nixlore.dev> <539002.patch.2006972d1a2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539002#discussion_r3839351448
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/ladybird/package.nix b/pkgs/by-name/la/ladybird/package.nix
> @@ -105,6 +157,10 @@ stdenv.mkDerivation (finalAttrs: {
>      rustc
>      qt6Packages.wrapQtAppsHook
>      libtommath
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isLinux [
> +    # glslangValidator is used to build the Vulkan DMABUF image shaders.

```suggestion
```

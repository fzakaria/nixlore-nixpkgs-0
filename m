From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skia: 144-unstable-2025-12-02 -> 148-unstable-2026-06-23, ladybird: 0-unstable-2026-06-05 -> 0-unstable-2026-07-06
Date: Sun, 23 Aug 2026 19:10:03 +0000
Message-ID: <539002.rc3839351251@nixpkgs.nixlore.dev>
In-Reply-To: <539002.patch.2006972d1a2e@nixpkgs.nixlore.dev>
References: <539002@nixpkgs.nixlore.dev> <539002.patch.2006972d1a2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539002#discussion_r3839351251
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/ladybird/package.nix b/pkgs/by-name/la/ladybird/package.nix
> @@ -148,6 +196,11 @@ stdenv.mkDerivation (finalAttrs: {
>    ++ lib.optionals stdenv.hostPlatform.isLinux [
>      libpulseaudio.dev
>      qt6Packages.qtwayland
> +    # Vulkan GPU painting; on Linux this also enables shareable DMABUF images,
> +    # for which CMake now requires VulkanMemoryAllocator (and glslangValidator).

```suggestion
```

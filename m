From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] koboldcpp: refactor, 1.119 -> 1.124
Date: Sun, 23 Aug 2026 18:58:28 +0000
Message-ID: <537338.rc3839326160@nixpkgs.nixlore.dev>
In-Reply-To: <537338.patch.c35a372aa83b@nixpkgs.nixlore.dev>
References: <537338@nixpkgs.nixlore.dev> <537338.patch.c35a372aa83b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537338#discussion_r3839326160
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
> @@ -237,7 +242,8 @@ effectiveStdenv.mkDerivation (finalAttrs: {
>        HIPFLAGS = "-I${rocmPath}/include";
>      }
>      // lib.optionalAttrs vulkanSupport {
> -      # 1.119's vulkan-shaders-gen recipe prefers bundled glslc-linux when this is set
> +      # 1.119's vulkan-shaders-gen recipe prefers bundled glslc-linux when this
> +      # is set

We can keep this on one line, we are not afraid of 85 character lines in this house 😂

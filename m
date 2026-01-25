From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rocmPackages: 7.0.2 -> 7.1.1
Date: Sun, 25 Jan 2026 00:17:32 +0000
Message-ID: <481349.rc2724728043@nixpkgs.nixlore.dev>
In-Reply-To: <481349.patch.12c0d4c888d9@nixpkgs.nixlore.dev>
References: <481349@nixpkgs.nixlore.dev> <481349.patch.12c0d4c888d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481349#discussion_r2724728043
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/amdsmi/default.nix b/pkgs/development/rocm-modules/amdsmi/default.nix
> @@ -41,6 +41,12 @@ stdenv.mkDerivation (finalAttrs: {
>      cp ./include/amd_smi/impl/amd_hsmp.h ./esmi_ib_library/include/asm/amd_hsmp.h
>    '';
>  
> +  patches = [
> +    # Fix error: redefinition of 'struct drm_color_ctm_3x4'
> +    # https://github.com/ROCm/amdsmi/pull/165
> +    ./drm-struct-redefinition-fix.patch

https://github.com/ROCm/amdsmi/pull/165

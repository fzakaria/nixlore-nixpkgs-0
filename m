From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amdvlk,nixos/amdvlk: drop
Date: Sat, 20 Sep 2025 16:52:06 +0000
Message-ID: <444693.rc2365712102@nixpkgs.nixlore.dev>
In-Reply-To: <444693.patch.a0201020e257@nixpkgs.nixlore.dev>
References: <444693@nixpkgs.nixlore.dev> <444693.patch.a0201020e257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444693#discussion_r2365712102
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/gpu-accel.chapter.md b/nixos/doc/manual/configuration/gpu-accel.chapter.md
> @@ -129,25 +129,7 @@ vulkan-tools package.
> [...]
> -
> -  # Force radv
> -  environment.variables.AMD_VULKAN_ICD = "RADV";
> -  # Or
> -  environment.variables.VK_ICD_FILENAMES = "/run/opengl-driver/share/vulkan/icd.d/radeon_icd.x86_64.json";
> -}
> -```
> +supported through either radv, which is part of mesa.

```suggestion
supported through the RADV driver, which is part of mesa.
```

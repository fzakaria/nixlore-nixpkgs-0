From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amdvlk,nixos/amdvlk: drop
Date: Sun, 21 Sep 2025 12:37:04 +0000
Message-ID: <444693.rc2366211827@nixpkgs.nixlore.dev>
In-Reply-To: <444693.rc2365968765@nixpkgs.nixlore.dev>
References: <444693@nixpkgs.nixlore.dev> <444693.rc2365968765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444693#discussion_r2366211827
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/gpu-accel.chapter.md b/nixos/doc/manual/configuration/gpu-accel.chapter.md
> @@ -97,7 +97,7 @@ example:
> 
>  ```ShellSession
>  $ export \
> -  VK_ICD_FILENAMES=`nix-build '<nixpkgs>' --no-out-link -A amdvlk`/share/vulkan/icd.d/amd_icd64.json
> +  VK_ICD_FILENAMES=`nix-build '<nixpkgs>' --no-out-link -A mesa`/share/vulkan/icd.d/radeon_icdx86_64.json
>  ```
>  The second mechanism is to add the Vulkan driver package to

I just changed the example so it didn't use amdvlk, maybe removing that would be fine now. I'm not 100% sure though.

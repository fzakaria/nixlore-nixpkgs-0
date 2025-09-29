From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amdvlk,nixos/amdvlk: drop
Date: Mon, 29 Sep 2025 14:37:44 +0000
Message-ID: <444693.rc2388233212@nixpkgs.nixlore.dev>
In-Reply-To: <444693.rc2365968765@nixpkgs.nixlore.dev>
References: <444693@nixpkgs.nixlore.dev> <444693.rc2365968765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444693#discussion_r2388233212
X-GitHub-Login: JohnRTitor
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

@pyrox0 Please remove this section as RADV doesn't need to be configured.

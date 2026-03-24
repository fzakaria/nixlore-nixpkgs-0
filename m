From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.nvidiaPackages.production: 580.142 -> 595.58.03
Date: Tue, 24 Mar 2026 19:07:19 +0000
Message-ID: <503107.rc2983716289@nixpkgs.nixlore.dev>
In-Reply-To: <503107.patch.e832e9f66902@nixpkgs.nixlore.dev>
References: <503107@nixpkgs.nixlore.dev> <503107.patch.e832e9f66902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503107#discussion_r2983716289
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
> @@ -157,6 +157,16 @@ rec {
>    # If you add a legacy driver here, also update `top-level/linux-kernels.nix`,
>    # adding to the `nvidia_x11_legacy*` entries.
>  
> +  # LTSB supported until Aug 2028
> +  legacy_580 = generic {

This should have a release notes entry to reduce the surprise for users of GPUs now unsupported by the default driver

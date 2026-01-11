From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] rocmPackages: 6.4.3 -> 7.0.2
Date: Sun, 11 Jan 2026 03:02:35 +0000
Message-ID: <469378.rc2679181877@nixpkgs.nixlore.dev>
In-Reply-To: <469378.rc2669653249@nixpkgs.nixlore.dev>
References: <469378@nixpkgs.nixlore.dev> <469378.rc2669653249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469378#discussion_r2679181877
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/composable_kernel/default.nix b/pkgs/development/rocm-modules/composable_kernel/default.nix
> @@ -50,7 +54,7 @@ let
>        targets = [
>          "device_grouped_conv1d_fwd_instance"
>          "device_grouped_conv2d_fwd_instance"
> -        "device_grouped_conv2d_fwd_bias_relu_instance"
> +        # "device_grouped_conv2d_fwd_bias_relu_instance"

Oops, I had missed some updates in this file and it was missing some instances (causing the final composable_kernel build to do too much work not split into parts).

Fixed now.

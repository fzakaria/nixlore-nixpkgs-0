From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] rocmPackages: 6.4.3 -> 7.0.2
Date: Wed, 07 Jan 2026 18:36:18 +0000
Message-ID: <469378.rc2669653249@nixpkgs.nixlore.dev>
In-Reply-To: <469378.patch.fc1f8110e84b@nixpkgs.nixlore.dev>
References: <469378@nixpkgs.nixlore.dev> <469378.patch.fc1f8110e84b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469378#discussion_r2669653249
X-GitHub-Login: Flakebi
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

Are these commented out because they fail or don’t exist anymore?
Maybe add a comment explaining why :)

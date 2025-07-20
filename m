From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mozjpeg-lossless-optimization: rename from snake case, do some cleanup
Date: Sun, 20 Jul 2025 12:04:16 +0000
Message-ID: <426394.rc2217783133@nixpkgs.nixlore.dev>
In-Reply-To: <426394.rc2217773388@nixpkgs.nixlore.dev>
References: <426394@nixpkgs.nixlore.dev> <426394.rc2217773388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426394#discussion_r2217783133
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kc/kcc/package.nix b/pkgs/by-name/kc/kcc/package.nix
> @@ -32,7 +32,7 @@ python3.pkgs.buildPythonApplication rec {
>      raven
>      requests
>      natsort
> -    mozjpeg_lossless_optimization
> +    mozjpeg-lossless.optimization

Thanks for catching my typo, fixed.

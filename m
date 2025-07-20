From: "adfaure" <adfaure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mozjpeg-lossless-optimization: rename from snake case, do some cleanup
Date: Sun, 20 Jul 2025 11:31:24 +0000
Message-ID: <426394.rc2217773388@nixpkgs.nixlore.dev>
In-Reply-To: <426394.patch.6b4d6c2e29cc@nixpkgs.nixlore.dev>
References: <426394@nixpkgs.nixlore.dev> <426394.patch.6b4d6c2e29cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426394#discussion_r2217773388
X-GitHub-Login: adfaure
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

```suggestion
    mozjpeg-lossless-optimization
```

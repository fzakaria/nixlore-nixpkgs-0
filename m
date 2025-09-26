From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xformers: 0.0.32.post2 -> 0.0.30
Date: Fri, 26 Sep 2025 23:29:37 +0000
Message-ID: <446320.rc2383665493@nixpkgs.nixlore.dev>
In-Reply-To: <446320.patch.69e7d9b057df@nixpkgs.nixlore.dev>
References: <446320@nixpkgs.nixlore.dev> <446320.patch.69e7d9b057df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446320#discussion_r2383665493
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xformers/default.nix b/pkgs/development/python-modules/xformers/default.nix
> @@ -31,21 +31,19 @@
>  }:
>  let
>    inherit (torch) cudaCapabilities cudaPackages cudaSupport;
> -  version = "0.0.32.post2";
> +  version = "0.0.30";

```suggestion
  # Do not update without testing pkgsCuda.python3Packages.xformers:
  # version 0.0.32.post2 was confirmed to break CUDA.
  # Remove this note once the latest published revision "just works".
  version = "0.0.30";
```

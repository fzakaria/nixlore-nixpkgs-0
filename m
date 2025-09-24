From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] OpenOrbitalOptimizer: 0.1.0 -> 0.2.0
Date: Wed, 24 Sep 2025 12:35:12 +0000
Message-ID: <445777.rc2375644066@nixpkgs.nixlore.dev>
In-Reply-To: <445777.patch.aa44fc1b08f7@nixpkgs.nixlore.dev>
References: <445777@nixpkgs.nixlore.dev> <445777.patch.aa44fc1b08f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445777#discussion_r2375644066
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openorbitaloptimizer/package.nix b/pkgs/by-name/op/openorbitaloptimizer/package.nix
> @@ -2,44 +2,40 @@
> [...]
> -  version = "0.1.0";
> +  version = "0.2.0";
>  
>    src = fetchFromGitHub {
> -    owner = "susilethola";
> +    owner = "susilehtola";
>      repo = "openorbitaloptimizer";
>      rev = "v${version}";

```suggestion
    tag = "v${version}";
```

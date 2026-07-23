From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] krr: 1.7.1 -> 1.28.0
Date: Thu, 23 Jul 2026 10:57:23 +0000
Message-ID: <502031.rc3637555036@nixpkgs.nixlore.dev>
In-Reply-To: <502031.patch.59337f5954a1@nixpkgs.nixlore.dev>
References: <502031@nixpkgs.nixlore.dev> <502031.patch.59337f5954a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502031#discussion_r3637555036
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prometrix/default.nix b/pkgs/development/python-modules/prometrix/default.nix
> @@ -3,44 +3,47 @@
> [...]
> +    hash = "sha256-V4lG47vn+nXa1H8Tp/RsZ2KUk7HhojrzNZQBlnWL1eE=";
>    };
>  
> -  pythonRelaxDeps = [
> -    "pydantic"
> -    "urllib3"
> +  # The stale 0.5.x upper bound excludes the compatible 0.7 release.
> +  pythonRelaxDeps = [ "prometheus-api-client" ];



```suggestion
  pythonRelaxDeps = [
    # The stale 0.5.x upper bound excludes the compatible 0.7 release.
    "pomotheus-api-client"
  ];
```

From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] krr: 1.7.1 -> 1.28.0
Date: Sun, 22 Mar 2026 02:03:12 +0000
Message-ID: <502031.rc2970669509@nixpkgs.nixlore.dev>
In-Reply-To: <502031.patch.59337f5954a1@nixpkgs.nixlore.dev>
References: <502031@nixpkgs.nixlore.dev> <502031.patch.59337f5954a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502031#discussion_r2970669509
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prometrix/default.nix b/pkgs/development/python-modules/prometrix/default.nix
> @@ -3,44 +3,47 @@
> [...]
> -    # https://github.com/robusta-dev/prometrix/issues/19
> -    rev = "35128847d46016b88455e0a98f0eeec08d042107";
> -    hash = "sha256-g8ZqgL9ETVwpKLMQS7s7A4GpSGfaFEDLOr8JBvFl2C4=";
> +    rev = "e84d6639226aea5f9ef1ea565d1932bf29807344";
> +    hash = "sha256-V4lG47vn+nXa1H8Tp/RsZ2KUk7HhojrzNZQBlnWL1eE=";
>    };
>  
>    pythonRelaxDeps = [

```suggestion
  pythonRelaxDeps = true;
```

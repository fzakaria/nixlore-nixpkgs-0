From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whichllm: init at 0.5.7
Date: Wed, 03 Jun 2026 21:53:45 +0000
Message-ID: <522384.rc3352159500@nixpkgs.nixlore.dev>
In-Reply-To: <522384.patch.c48ddafb964c@nixpkgs.nixlore.dev>
References: <522384@nixpkgs.nixlore.dev> <522384.patch.c48ddafb964c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522384#discussion_r3352159500
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dbgpu/default.nix b/pkgs/development/python-modules/dbgpu/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  optional-dependencies = {
> +    fuzz = [ thefuzz ];
> +  };
> +
> +  pythonImportsCheck = [ "dbgpu" ];
> +
> +  meta = {
> +    description = "A small, easy-to-use open source database of over 2000 GPUs with architecture, manufacturing, API support and performance details";

```suggestion
    description = "Small, easy-to-use open source database of over 2000 GPUs with architecture, manufacturing, API support and performance details";
```
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes

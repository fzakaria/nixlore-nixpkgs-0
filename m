From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vllm: 0.16.0 -> 0.24.0
Date: Wed, 27 May 2026 14:30:24 +0000
Message-ID: <498040.rc3311490500@nixpkgs.nixlore.dev>
In-Reply-To: <498040@nixpkgs.nixlore.dev>
References: <498040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498040#discussion_r3311490500
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
> @@ -335,14 +342,14 @@ in
>  
>  buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
>    pname = "vllm";
> -  version = "0.16.0";
> +  version = "0.19.0";

```suggestion
  version = "0.21.0";
```

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] home-assistant: 2026.9.4 -> 2026.10.0
Date: Wed, 07 Oct 2026 18:52:22 +0000
Message-ID: <571402.rc4210729952@nixpkgs.nixlore.dev>
In-Reply-To: <571402.patch.1bb9a4807dbf@nixpkgs.nixlore.dev>
References: <571402@nixpkgs.nixlore.dev> <571402.patch.1bb9a4807dbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571402#discussion_r4210729952
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/monarchmoneycommunity/default.nix b/pkgs/development/python-modules/monarchmoneycommunity/default.nix
> @@ -29,7 +30,10 @@ buildPythonPackage (finalAttrs: {
>      oathtool
>    ];
>  
> -  nativeCheckInputs = [ pytestCheckHook ];
> +  nativeCheckInputs = [
> +    git

```suggestion
    gitMinimal
```

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.flashinfer-python: 0.6.4 -> 0.7.1
Date: Mon, 12 Oct 2026 13:21:35 +0000
Message-ID: <526691.rc4248487560@nixpkgs.nixlore.dev>
In-Reply-To: <526691.rc3750995437@nixpkgs.nixlore.dev>
References: <526691@nixpkgs.nixlore.dev> <526691.rc3750995437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526691#discussion_r4248487560
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flashinfer-python/default.nix b/pkgs/development/python-modules/flashinfer-python/default.nix
> @@ -77,31 +94,65 @@ buildPythonPackage (finalAttrs: {
> [...]
>      tqdm
>    ];
>  
> +  preCheck = ''
> +    export FLASHINFER_WORKSPACE_BASE=$(mktemp -d)
> +  '';
> +  nativeCheckInputs = [
> +    # nvshmem4py

```suggestion
```
or we add a short comment why this is commented

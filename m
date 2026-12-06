From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.safehttpx: 0.1.7 -> 0.2.0
Date: Sun, 06 Dec 2026 13:35:19 +0000
Message-ID: <584847.rc4816997900@nixpkgs.nixlore.dev>
In-Reply-To: <584847.patch.6da1104b3c98@nixpkgs.nixlore.dev>
References: <584847@nixpkgs.nixlore.dev> <584847.patch.6da1104b3c98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584847#discussion_r4816997900
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/safehttpx/default.nix b/pkgs/development/python-modules/safehttpx/default.nix
> @@ -3,25 +3,25 @@
>    buildPythonPackage,
>    fetchPypi,
>    hatchling,
> -  httpx,
> +  httpx2,
>  }:
>  
>  buildPythonPackage rec {

```suggestion
buildPythonPackage (finalAttrs: {
```

nit: consider swapping to finalAttrs pattern :)

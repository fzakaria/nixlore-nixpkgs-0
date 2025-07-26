From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python313Packages.lmfit: 1.3.3 -> 1.3.4
Date: Sat, 26 Jul 2025 13:13:38 +0000
Message-ID: <426868.rc2232923302@nixpkgs.nixlore.dev>
In-Reply-To: <426868.patch.6506f0789728@nixpkgs.nixlore.dev>
References: <426868@nixpkgs.nixlore.dev> <426868.patch.6506f0789728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426868#discussion_r2232923302
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lmfit/default.nix b/pkgs/development/python-modules/lmfit/default.nix
> @@ -50,21 +48,21 @@ buildPythonPackage rec {
> [...]
> +  meta = {
>      description = "Least-Squares Minimization with Bounds and Constraints";
>      homepage = "https://lmfit.github.io/lmfit-py/";
>      changelog = "https://github.com/lmfit/lmfit-py/releases/tag/${version}";
> -    license = licenses.bsd3;
> -    maintainers = with maintainers; [ nomeata ];
> +    license = lib.licenses.bsd3;
> +    maintainers = with lib.maintainers; [ nomeata ];

Maybe it would be more honest to
```suggestion
    maintainers = with lib.maintainers; [ ];
```
since I am not longer using this library. Do you want to add yourself?

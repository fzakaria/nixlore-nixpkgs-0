From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pybind11: catch -> catch2
Date: Thu, 21 Aug 2025 23:35:08 +0000
Message-ID: <431558.rc2292346257@nixpkgs.nixlore.dev>
In-Reply-To: <431558.patch.9378e3a8abbb@nixpkgs.nixlore.dev>
References: <431558@nixpkgs.nixlore.dev> <431558.patch.9378e3a8abbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431558#discussion_r2292346257
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pybind11/default.nix b/pkgs/development/python-modules/pybind11/default.nix
> @@ -99,6 +100,10 @@ buildPythonPackage rec {
>      "test_cross_module_exception_translator"
>    ];
>  
> +  postInstallCheck = ''

```suggestion
  postCheck = ''
```
is `postInstallCheck` for Python packages

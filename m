From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.udtools: 0.2.7 -> 0.2.8; enable tests
Date: Tue, 23 Jun 2026 09:19:16 +0000
Message-ID: <533186.rc3458502675@nixpkgs.nixlore.dev>
In-Reply-To: <533186.patch.b95a54281d05@nixpkgs.nixlore.dev>
References: <533186@nixpkgs.nixlore.dev> <533186.patch.b95a54281d05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533186#discussion_r3458502675
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/udtools/default.nix b/pkgs/development/python-modules/udtools/default.nix
> @@ -31,6 +32,8 @@ buildPythonPackage (finalAttrs: {
>      regex
>    ];
>  
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
>    # pycheck tests are not enabled because they try to import packages/types
>    # that I can't seem to find anywhere on the internet.
>    # https://github.com/UniversalDependencies/tools/issues/158

```suggestion
```

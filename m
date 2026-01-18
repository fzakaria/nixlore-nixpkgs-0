From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/43] treewide: remove superfluous pythonOlder "3.9"
Date: Sun, 18 Jan 2026 18:10:04 +0000
Message-ID: <481332.rc2702612475@nixpkgs.nixlore.dev>
In-Reply-To: <481332.patch.aca8316ca2d8@nixpkgs.nixlore.dev>
References: <481332@nixpkgs.nixlore.dev> <481332.patch.aca8316ca2d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481332#discussion_r2702612475
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaraco-text/default.nix b/pkgs/development/python-modules/jaraco-text/default.nix
> @@ -33,8 +32,7 @@ buildPythonPackage rec {
>      jaraco-context
>      jaraco-functools
>      inflect
> -  ]
> -  ++ lib.optionals (pythonOlder "3.9") [ importlib-resources ];
> +  ];
>  
>    nativeCheckInputs = [ pytestCheckHook ] ++ lib.optionals (pythonOlder "3.10") [ pathlib2 ];

```suggestion
  nativeCheckInputs = [ pytestCheckHook ];
```

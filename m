From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytask: 0.5.8 -> 0.6.0
Date: Mon, 18 May 2026 20:55:57 +0000
Message-ID: <521576.rc3262082932@nixpkgs.nixlore.dev>
In-Reply-To: <521576.patch.1085cd5f2f54@nixpkgs.nixlore.dev>
References: <521576@nixpkgs.nixlore.dev> <521576.patch.1085cd5f2f54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521576#discussion_r3262082932
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytask/default.nix b/pkgs/development/python-modules/pytask/default.nix
> @@ -41,28 +41,34 @@ buildPythonPackage rec {
> [...]
>      pexpect
> -    pytest-xdist
> +    pytestCheckHook
>      syrupy
>    ];
>  
> +  pytestFlags = [ "--snapshot-warn-unused" ];
> +

```suggestion
  pythonImportsCheck = [ "pytask" ];
```

If you don't mind.

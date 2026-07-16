From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.autopxd2: 3.2.2 -> 3.2.3
Date: Thu, 16 Jul 2026 15:15:36 +0000
Message-ID: <532063.rc3596682883@nixpkgs.nixlore.dev>
In-Reply-To: <532063.patch.e45b4c3064d7@nixpkgs.nixlore.dev>
References: <532063@nixpkgs.nixlore.dev> <532063.patch.e45b4c3064d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532063#discussion_r3596682883
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/autopxd2/default.nix b/pkgs/development/python-modules/autopxd2/default.nix
> @@ -34,6 +35,15 @@ buildPythonPackage rec {
>      pytestCheckHook
>    ];
>  
> +  # real_headers tests download headers at runtime
> +  # libclang tests need clang2 python module

```suggestion
```

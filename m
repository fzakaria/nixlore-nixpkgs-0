From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytask: 0.5.8 -> 0.6.0
Date: Mon, 18 May 2026 20:52:57 +0000
Message-ID: <521576.rc3262063971@nixpkgs.nixlore.dev>
In-Reply-To: <521576.patch.1085cd5f2f54@nixpkgs.nixlore.dev>
References: <521576@nixpkgs.nixlore.dev> <521576.patch.1085cd5f2f54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521576#discussion_r3262063971
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytask/default.nix b/pkgs/development/python-modules/pytask/default.nix
> @@ -41,28 +41,34 @@ buildPythonPackage rec {
> [...]
> -    pytestCheckHook
>      cloudpickle
>      git
>      nbmake
> +    networkx
>      pexpect
> -    pytest-xdist
> +    pytestCheckHook

```suggestion
    pytest-xdist
    pytestCheckHook
```

Feel free to keep pytest-xdist as it speeds up the tests (8 vs. 40 seconds on my machine).

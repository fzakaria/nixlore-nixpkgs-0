From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-tsp: init at 0.5.0
Date: Wed, 23 Jul 2025 13:57:47 +0000
Message-ID: <427160.rc2225707180@nixpkgs.nixlore.dev>
In-Reply-To: <427160.patch.773376f23694@nixpkgs.nixlore.dev>
References: <427160@nixpkgs.nixlore.dev> <427160.patch.773376f23694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427160#discussion_r2225707180
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-tsp/default.nix b/pkgs/development/python-modules/python-tsp/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    pytestCheckHook
> +    mock
> +  ];
> +
> +  pythonImportsCheck = [ "python_tsp" ];
> +
> +  meta = {
> +    description = "Library for solving typical Traveling Salesperson Problems (TSP).";

```suggestion
  meta = {
    description = "Library for solving typical Traveling Salesperson Problems (TSP)";
```

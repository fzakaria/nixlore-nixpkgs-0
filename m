From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] changedetection-io: 0.49.4 -> 0.50.14
Date: Fri, 10 Oct 2025 16:53:54 +0000
Message-ID: <445661.rc2421234218@nixpkgs.nixlore.dev>
In-Reply-To: <445661.patch.8bef5b5978e9@nixpkgs.nixlore.dev>
References: <445661@nixpkgs.nixlore.dev> <445661.patch.8bef5b5978e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445661#discussion_r2421234218
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/changedetection-io/package.nix b/pkgs/by-name/ch/changedetection-io/package.nix
> @@ -39,45 +39,62 @@ python3.pkgs.buildPythonApplication rec {
> [...]
>    # tests can currently not be run in one pytest invocation and without docker
>    doCheck = false;
>  
> -  nativeCheckInputs = with python3.pkgs; [
> -    pytest-flask
> -    pytestCheckHook
> -  ];
> +  pythonImportChecs = [ "changedetectionio" ];

```suggestion
  pythonImportsCheck = [ "changedetectionio" ];
```

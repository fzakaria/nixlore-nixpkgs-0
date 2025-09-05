From: "kfollesdal" <kfollesdal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deltalake: 0.25.5 -> 1.1.2
Date: Fri, 05 Sep 2025 15:10:09 +0000
Message-ID: <440208.rc2325362400@nixpkgs.nixlore.dev>
In-Reply-To: <440208.patch.72c55a08cfbf@nixpkgs.nixlore.dev>
References: <440208@nixpkgs.nixlore.dev> <440208.patch.72c55a08cfbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440208#discussion_r2325362400
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deltalake/default.nix b/pkgs/development/python-modules/deltalake/default.nix
> @@ -61,10 +62,14 @@ buildPythonPackage rec {
>      pytestCheckHook
>      pandas
>      polars
> +    deprecated
> +    arro3-core
>      pytest-benchmark
>      pytest-cov-stub
>      pytest-mock

Add `  pytest-timeout` so we do not skip some tests.
```suggestion
    pytest-mock,
    pytest-timeout,
```

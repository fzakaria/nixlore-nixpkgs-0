From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.submitit: fix build; 1.5.2 -> 1.5.3
Date: Sun, 26 Oct 2025 16:42:02 +0000
Message-ID: <455829.rc2463913935@nixpkgs.nixlore.dev>
In-Reply-To: <455829.patch.822c35fadb7c@nixpkgs.nixlore.dev>
References: <455829@nixpkgs.nixlore.dev> <455829.patch.822c35fadb7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455829#discussion_r2463913935
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/submitit/default.nix b/pkgs/development/python-modules/submitit/default.nix
> @@ -50,6 +50,9 @@ buildPythonPackage rec {
>      "test_nested_pickling"
>      "test_setup"
>      "test_requeuing"
> +    # event_loop is removed after pytest-asyncio 1.x
> +    "test_result"
> +    "test_result_single"

```suggestion
```
Use `pytest-asyncio_0` instead.

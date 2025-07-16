From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python3Packages.click: 8.1.8 -> 8.2.1
Date: Wed, 16 Jul 2025 23:04:33 +0000
Message-ID: <425929.rc2211782403@nixpkgs.nixlore.dev>
In-Reply-To: <425929@nixpkgs.nixlore.dev>
References: <425929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425929#discussion_r2211782403
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/click/default.nix b/pkgs/development/python-modules/click/default.nix
> @@ -17,26 +17,60 @@
> [...]
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    less
> +  ];
>  
>    disabledTests = [
>      # test fails with filename normalization on zfs
>      "test_file_surrogates"

```suggestion
```
That happens with other packages too and is no reason to disable the test but rather to change ZFS settings.

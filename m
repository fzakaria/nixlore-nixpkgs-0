From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.setproctitle: 1.3.6 -> 1.3.7
Date: Mon, 22 Sep 2025 04:36:02 +0000
Message-ID: <444696.rc2366697123@nixpkgs.nixlore.dev>
In-Reply-To: <444696.patch.daaa0f2d902e@nixpkgs.nixlore.dev>
References: <444696@nixpkgs.nixlore.dev> <444696.patch.daaa0f2d902e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444696#discussion_r2366697123
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/setproctitle/default.nix b/pkgs/development/python-modules/setproctitle/default.nix
> @@ -5,31 +5,35 @@
> [...]
> +  ];
>  
> -  # tries to compile programs with dependencies that aren't available
> -  disabledTestPaths = [ "tests/setproctitle_test.py" ];
> +  pythonImportsCheck = [ "setproctitle" ];
>  
> -  meta = with lib; {
> +  meta = rec {

```suggestion
  meta = {
```

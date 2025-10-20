From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.regex: rework
Date: Mon, 20 Oct 2025 22:24:34 +0000
Message-ID: <454008.rc2446266845@nixpkgs.nixlore.dev>
In-Reply-To: <454008.patch.a84ad3b71b6b@nixpkgs.nixlore.dev>
References: <454008@nixpkgs.nixlore.dev> <454008.patch.a84ad3b71b6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454008#discussion_r2446266845
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/regex/default.nix b/pkgs/development/python-modules/regex/default.nix
> @@ -24,13 +30,15 @@ buildPythonPackage rec {
>  
>    pythonImportsCheck = [ "regex" ];
>  
> -  meta = with lib; {
> +  passthru.updateScript = nix-update-script { };

That's the default for `buildPythonPackage`.
```suggestion
```

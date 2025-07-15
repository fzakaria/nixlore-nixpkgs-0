From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] home-assistant: 2025.7.1 -> 2025.7.2
Date: Tue, 15 Jul 2025 02:58:26 +0000
Message-ID: <425268.rc2206178610@nixpkgs.nixlore.dev>
In-Reply-To: <425268.patch.0e210f2705a1@nixpkgs.nixlore.dev>
References: <425268@nixpkgs.nixlore.dev> <425268.patch.0e210f2705a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425268#discussion_r2206178610
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gios/default.nix b/pkgs/development/python-modules/gios/default.nix
> @@ -15,7 +15,7 @@
>  
>  buildPythonPackage rec {
>    pname = "gios";
> -  version = "6.0.0";
> +  version = "6.1.1";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.11";

```suggestion
  disabled = pythonOlder "3.12";
```

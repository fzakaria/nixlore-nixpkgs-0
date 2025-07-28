From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.trakit: 0.2.2 -> 0.2.4
Date: Mon, 28 Jul 2025 20:26:02 +0000
Message-ID: <429038.rc2237799374@nixpkgs.nixlore.dev>
In-Reply-To: <429038.patch.6cb9515a1801@nixpkgs.nixlore.dev>
References: <429038@nixpkgs.nixlore.dev> <429038.patch.6cb9515a1801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429038#discussion_r2237799374
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trakit/default.nix b/pkgs/development/python-modules/trakit/default.nix
> @@ -20,7 +20,7 @@
>  
>  buildPythonPackage rec {
>    pname = "trakit";
> -  version = "0.2.2";
> +  version = "0.2.4";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.9";

```suggestion
  disabled = pythonOlder "3.11";
```

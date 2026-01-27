From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pymssql: 2.3.7 -> 2.3.11
Date: Tue, 27 Jan 2026 13:27:56 +0000
Message-ID: <468638.rc2732015825@nixpkgs.nixlore.dev>
In-Reply-To: <468638.patch.eb053efcd749@nixpkgs.nixlore.dev>
References: <468638@nixpkgs.nixlore.dev> <468638.patch.eb053efcd749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468638#discussion_r2732015825
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymssql/default.nix b/pkgs/development/python-modules/pymssql/default.nix
> @@ -13,20 +13,21 @@
> [...]
>  
> -  src = fetchPypi {
> -    inherit pname version;
> -    hash = "sha256-Xm15x7HOxArr7EsJnG5EXMqsJFGeXnZ7SaTm9IwIflA=";
> +  src = fetchFromGitHub {
> +    owner = "pymssql";
> +    repo = "pymssql";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```

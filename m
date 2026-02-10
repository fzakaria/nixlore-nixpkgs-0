From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyiceberg: 0.10.0 -> 0.11.0
Date: Tue, 10 Feb 2026 23:30:47 +0000
Message-ID: <489002.rc2790770853@nixpkgs.nixlore.dev>
In-Reply-To: <489002.patch.02fb1c031a06@nixpkgs.nixlore.dev>
References: <489002@nixpkgs.nixlore.dev> <489002.patch.02fb1c031a06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489002#discussion_r2790770853
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyiceberg-core/default.nix b/pkgs/development/python-modules/pyiceberg-core/default.nix
> @@ -42,20 +48,32 @@ buildPythonPackage rec {
>    pythonImportsCheck = [ "pyiceberg_core" ];
>  
>    nativeCheckInputs = [
> +    datafusion
> +    fastavro
> +    pyiceberg
>      pyarrow
> +    pydantic-core

Should be `pyiceberg[sql-sqlite,pyarrow]`

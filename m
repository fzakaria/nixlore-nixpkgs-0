From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.arcam-fmj: update disabled
Date: Sun, 27 Jul 2025 14:27:26 +0000
Message-ID: <428169.rc2234009552@nixpkgs.nixlore.dev>
In-Reply-To: <428169.patch.18c4f85db4bf@nixpkgs.nixlore.dev>
References: <428169@nixpkgs.nixlore.dev> <428169.patch.18c4f85db4bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428169#discussion_r2234009552
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/arcam-fmj/default.nix b/pkgs/development/python-modules/arcam-fmj/default.nix
> @@ -15,7 +15,7 @@
>  
>  buildPythonPackage rec {
>    pname = "arcam-fmj";
> -  version = "1.8.1";
> +  version = "2.0.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.11";
```

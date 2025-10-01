From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.pyvesync: 2.1.18 -> 3.0.0
Date: Wed, 01 Oct 2025 11:31:35 +0000
Message-ID: <446096.rc2394257531@nixpkgs.nixlore.dev>
In-Reply-To: <446096.patch.4646b299d68e@nixpkgs.nixlore.dev>
References: <446096@nixpkgs.nixlore.dev> <446096.patch.4646b299d68e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446096#discussion_r2394257531
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyvesync/default.nix b/pkgs/development/python-modules/pyvesync/default.nix
> @@ -1,17 +1,19 @@
> [...]
>  
>  buildPythonPackage rec {
>    pname = "pyvesync";
> -  version = "2.1.18";
> +  version = "3.0.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.6";

```suggestion
  disabled = pythonOlder "3.11";
```
or remove

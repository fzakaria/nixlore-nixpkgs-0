From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.airthings-ble: 1.1.0 -> 1.1.1
Date: Mon, 29 Sep 2025 12:34:15 +0000
Message-ID: <447145.rc2387778197@nixpkgs.nixlore.dev>
In-Reply-To: <447145.patch.749ef6ff1dd1@nixpkgs.nixlore.dev>
References: <447145@nixpkgs.nixlore.dev> <447145.patch.749ef6ff1dd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447145#discussion_r2387778197
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/airthings-ble/default.nix b/pkgs/development/python-modules/airthings-ble/default.nix
> @@ -15,7 +15,7 @@
>  
>  buildPythonPackage rec {
>    pname = "airthings-ble";
> -  version = "1.1.0";
> +  version = "1.1.1";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.12";

```suggestion
  disabled = pythonOlder "3.11";
```
or remove

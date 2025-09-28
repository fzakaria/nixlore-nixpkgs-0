From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pynacl: 1.5.0 -> 1.6.0; adopt
Date: Sun, 28 Sep 2025 15:28:11 +0000
Message-ID: <446510.rc2386113242@nixpkgs.nixlore.dev>
In-Reply-To: <446510.patch.74ddb2ff68f8@nixpkgs.nixlore.dev>
References: <446510@nixpkgs.nixlore.dev> <446510.patch.74ddb2ff68f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446510#discussion_r2386113242
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynacl/default.nix b/pkgs/development/python-modules/pynacl/default.nix
> @@ -22,20 +21,13 @@ buildPythonPackage rec {
>  
>    disabled = pythonOlder "3.6";

```suggestion
  disabled = pythonOlder "3.8";
```
or remove

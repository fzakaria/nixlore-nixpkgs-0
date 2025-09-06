From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tuya-device-sharing-sdk: 0.2.1 -> 0.2.4
Date: Sat, 06 Sep 2025 22:34:21 +0000
Message-ID: <440777.rc2328390600@nixpkgs.nixlore.dev>
In-Reply-To: <440777.patch.77561c9d5884@nixpkgs.nixlore.dev>
References: <440777@nixpkgs.nixlore.dev> <440777.patch.77561c9d5884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440777#discussion_r2328390600
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tuya-device-sharing-sdk/default.nix b/pkgs/development/python-modules/tuya-device-sharing-sdk/default.nix
> @@ -9,15 +9,15 @@
>  }:
>  let
>    pname = "tuya-device-sharing-sdk";
> -  version = "0.2.1";
> +  version = "0.2.4";
>  in
>  buildPythonPackage {
>    format = "setuptools";

```suggestion
  pyproject = true;
```

From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.certbot: 5.4.0 -> 5.6.0
Date: Mon, 25 May 2026 20:01:58 +0000
Message-ID: <508197.rc3299774144@nixpkgs.nixlore.dev>
In-Reply-To: <508197.patch.be1f6a337333@nixpkgs.nixlore.dev>
References: <508197@nixpkgs.nixlore.dev> <508197.patch.be1f6a337333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508197#discussion_r3299774144
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/certbot/default.nix b/pkgs/development/python-modules/certbot/default.nix
> @@ -22,19 +22,19 @@
>    writeShellScriptBin,
>  }:
>  
> -buildPythonPackage rec {
> +buildPythonPackage (finalAttrs: {
>    pname = "certbot";
> -  version = "5.4.0";
> +  version = "5.5.0";

```suggestion
  version = "5.6.0";
```

From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qrcodegen: init at 1.8.0
Date: Tue, 12 Aug 2025 16:14:58 +0000
Message-ID: <432987.rc2270472068@nixpkgs.nixlore.dev>
In-Reply-To: <432987.rc2268536706@nixpkgs.nixlore.dev>
References: <432987@nixpkgs.nixlore.dev> <432987.rc2268536706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432987#discussion_r2270472068
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qrcodegen/default.nix b/pkgs/development/python-modules/qrcodegen/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "qrcodegen";
> +  pyproject = true;
> +
> +  inherit (qrcodegen)
> +    version
> +    src
> +    meta

```nix
meta = {
  inherit (qrcodegen.meta) license;
};
```

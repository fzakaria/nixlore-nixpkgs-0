From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pycayennelpp: init at 2.4.0
Date: Sat, 23 Aug 2025 19:43:58 +0000
Message-ID: <432342.rc2296288582@nixpkgs.nixlore.dev>
In-Reply-To: <432342.patch.e56b72e772f4@nixpkgs.nixlore.dev>
References: <432342@nixpkgs.nixlore.dev> <432342.patch.e56b72e772f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432342#discussion_r2296288582
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycayennelpp/default.nix b/pkgs/development/python-modules/pycayennelpp/default.nix
> @@ -0,0 +1,35 @@
> +{
> +  lib,
> +  python3Packages,

Not sure why this passed eval for both of you, it fails for me with this:

```
error: do not use python3Packages when building Python packages, specify each used package as a separate argument
```

This error message had been merged on April 1st in https://github.com/NixOS/nixpkgs/pull/394838.

(I will provide a fix eventually, but batched in a huge list of other changes so might take quite some while, if you want to fix it before, go ahead)

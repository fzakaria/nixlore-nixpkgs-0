From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.radios: relax pycountry version constraint
Date: Mon, 23 Mar 2026 17:40:46 +0000
Message-ID: <502729.rc2976567746@nixpkgs.nixlore.dev>
In-Reply-To: <502729.patch.bd7440b03d77@nixpkgs.nixlore.dev>
References: <502729@nixpkgs.nixlore.dev> <502729.patch.bd7440b03d77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502729#discussion_r2976567746
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/radios/default.nix b/pkgs/development/python-modules/radios/default.nix
> @@ -3,6 +3,7 @@
>    buildPythonPackage,
>    fetchFromGitHub,
>    poetry-core,
> +  pythonRelaxDepsHook,

```suggestion
```

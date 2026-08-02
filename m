From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyramid-jinja2: fix build
Date: Sun, 02 Aug 2026 15:25:18 +0000
Message-ID: <548396.rc3699509762@nixpkgs.nixlore.dev>
In-Reply-To: <548396.patch.748f708e7a68@nixpkgs.nixlore.dev>
References: <548396@nixpkgs.nixlore.dev> <548396.patch.748f708e7a68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548396#discussion_r3699509762
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyramid-jinja2/default.nix b/pkgs/development/python-modules/pyramid-jinja2/default.nix
> @@ -9,20 +9,23 @@
>    pytest-cov-stub,
>    zope-deprecation,
>    pyramid,
> +  setuptools_80,
>  }:
>  
>  buildPythonPackage rec {

```suggestion
buildPythonPackage (finalAttrs: {
```

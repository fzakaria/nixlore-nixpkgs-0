From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sphinx-mdinclude: fix build
Date: Sat, 14 Nov 2026 12:55:14 +0000
Message-ID: <588103.rc4573572785@nixpkgs.nixlore.dev>
In-Reply-To: <588103.rc4573572295@nixpkgs.nixlore.dev>
References: <588103@nixpkgs.nixlore.dev> <588103.rc4573572295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588103#discussion_r4573572785
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-mdinclude/default.nix b/pkgs/development/python-modules/sphinx-mdinclude/default.nix
> @@ -38,6 +38,10 @@ buildPythonPackage rec {
>  
>    nativeCheckInputs = [ pytestCheckHook ];
>  
> +  disabledTests = [
> +    "test_inline_html"

Add proper reason as comment beside it.

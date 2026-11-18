From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] maturin: build as Python application/module
Date: Wed, 18 Nov 2026 02:45:07 +0000
Message-ID: <589291.rc4608576735@nixpkgs.nixlore.dev>
In-Reply-To: <589291.patch.f9a6f6e6ccbf@nixpkgs.nixlore.dev>
References: <589291@nixpkgs.nixlore.dev> <589291.patch.f9a6f6e6ccbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589291#discussion_r4608576735
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -10755,6 +10727,8 @@ self: super: with self; {
>  
>    mattermostdriver = callPackage ../development/python-modules/mattermostdriver { };
>  
> +  maturin = toPythonModule pkgs.maturin;

Why would we do this rather than using `toPythonApplication` for `pkgs.maturin`?

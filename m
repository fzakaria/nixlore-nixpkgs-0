From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] maturin: build as Python application/module
Date: Sun, 22 Nov 2026 04:56:24 +0000
Message-ID: <589291.rc4656741856@nixpkgs.nixlore.dev>
In-Reply-To: <589291.rc4608576735@nixpkgs.nixlore.dev>
References: <589291@nixpkgs.nixlore.dev> <589291.rc4608576735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589291#discussion_r4656741856
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -10755,6 +10727,8 @@ self: super: with self; {
>  
>    mattermostdriver = callPackage ../development/python-modules/mattermostdriver { };
>  
> +  maturin = toPythonModule pkgs.maturin;

No deep reason, just that maturin is already in pkgs/by-name and has only been used as an application until now. I guess the reason to favor this way is that the merge bot can be used (at least until I, or someone else, fix this...).

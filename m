From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftlint: 0.59.0 -> 0.59.1, add linux support
Date: Wed, 30 Jul 2025 12:48:52 +0000
Message-ID: <429346.rc2242562184@nixpkgs.nixlore.dev>
In-Reply-To: <429346.patch.74b04d689b48@nixpkgs.nixlore.dev>
References: <429346@nixpkgs.nixlore.dev> <429346.patch.74b04d689b48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429346#discussion_r2242562184
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swiftlint/package.nix b/pkgs/by-name/sw/swiftlint/package.nix
> @@ -1,25 +1,61 @@
>  {
>    stdenvNoCC,
> +  stdenv,

I suggest just using `stdenv` for clarity and remove `stdenvNoCC`

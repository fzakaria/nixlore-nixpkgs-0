From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mro-unicode: fix version
Date: Sun, 11 Oct 2026 19:51:20 +0000
Message-ID: <567291.rc4242978877@nixpkgs.nixlore.dev>
In-Reply-To: <567291.rc4242040698@nixpkgs.nixlore.dev>
References: <567291@nixpkgs.nixlore.dev> <567291.rc4242040698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567291#discussion_r4242978877
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mr/mro-unicode/package.nix b/pkgs/by-name/mr/mro-unicode/package.nix
> @@ -6,7 +6,10 @@
>  
>  stdenvNoCC.mkDerivation {
>    pname = "mro-unicode";
> -  version = "unstable-2013-05-25";
> +  version = "0-unstable-2013-05-31";
> +
> +  strictDeps = true;

It's fine, I just wanted to make sure I understand the implications if any. I confirmed locally the contents of the package is the same with and without these, so no regression.

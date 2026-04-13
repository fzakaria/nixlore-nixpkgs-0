From: "awauck-sensonix" <awauck-sensonix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surf: fix build and force use of X11
Date: Mon, 13 Apr 2026 14:15:34 +0000
Message-ID: <508345.rc3073584820@nixpkgs.nixlore.dev>
In-Reply-To: <508345.rc3068014638@nixpkgs.nixlore.dev>
References: <508345@nixpkgs.nixlore.dev> <508345.rc3068014638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508345#discussion_r3073584820
X-GitHub-Login: awauck-sensonix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surf/package.nix b/pkgs/by-name/su/surf/package.nix
> @@ -20,16 +19,15 @@
> [...]
>  
>    # tarball is missing file common.h
>    src = fetchgit {
>      url = "git://git.suckless.org/surf";
> -    rev = version;
> -    sha256 = "1v926hiayddylq79n8l7dy51bm0dsa9n18nx9bkhg666cx973x4z";
> +    rev = "48517e586cdc98bc1af7115674b554cc70c8bc2e";
> +    sha256 = "0lnbr8c41npv5fi436b35lgb5k8h90ndrk9f1cqidzjpbsc3ba7s";

I have also made this change.

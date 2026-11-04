From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sane-backends: avoid LD_LIBRARY_PATH fuckery
Date: Wed, 04 Nov 2026 09:30:07 +0000
Message-ID: <582714.rc4465912619@nixpkgs.nixlore.dev>
In-Reply-To: <582714.rc4460578788@nixpkgs.nixlore.dev>
References: <582714@nixpkgs.nixlore.dev> <582714.rc4460578788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582714#discussion_r4465912619
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epkowa/package.nix b/pkgs/by-name/ep/epkowa/package.nix
> @@ -114,9 +114,6 @@ stdenv.mkDerivation rec {
>    '';
>  
>    postInstall = ''
> -    mkdir -p $out/etc/sane.d
> -    cp backend/epkowa.conf $out/etc/sane.d

Well it won't be installed now, but it may be useful to keep as a reference.

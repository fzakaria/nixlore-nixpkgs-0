From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sane-backends: avoid LD_LIBRARY_PATH fuckery
Date: Tue, 03 Nov 2026 21:20:57 +0000
Message-ID: <582714.rc4460578788@nixpkgs.nixlore.dev>
In-Reply-To: <582714.patch.6cd12581e718@nixpkgs.nixlore.dev>
References: <582714@nixpkgs.nixlore.dev> <582714.patch.6cd12581e718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582714#discussion_r4460578788
X-GitHub-Login: symphorien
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

this cp should remain I think.

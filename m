From: "nitinbhat972" <nitinbhat972@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cwal: 0.9.0 -> 0.10.1
Date: Mon, 31 Aug 2026 13:36:21 +0000
Message-ID: <558351.rc3894940613@nixpkgs.nixlore.dev>
In-Reply-To: <558351.rc3894786932@nixpkgs.nixlore.dev>
References: <558351@nixpkgs.nixlore.dev> <558351.rc3894786932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558351#discussion_r3894940613
X-GitHub-Login: nitinbhat972
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cw/cwal/package.nix b/pkgs/by-name/cw/cwal/package.nix
> @@ -35,9 +31,23 @@ stdenv.mkDerivation (finalAttrs: {
>      luajit
>    ];
>  
> -  postFixup = ''
> -    wrapProgram $out/bin/cwal \
> -      --prefix XDG_DATA_DIRS : $out/share

Yes. I migtated to using Nob instead of CMake so now I've more control on installation.

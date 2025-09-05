From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsLLVM.linuxPackages: kernel module fixes
Date: Fri, 05 Sep 2025 17:11:10 +0000
Message-ID: <440075.rc2325634238@nixpkgs.nixlore.dev>
In-Reply-To: <440075.patch.df4ee604e88c@nixpkgs.nixlore.dev>
References: <440075@nixpkgs.nixlore.dev> <440075.patch.df4ee604e88c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440075#discussion_r2325634238
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libdrm/package.nix b/pkgs/by-name/li/libdrm/package.nix
> @@ -9,7 +9,7 @@
>    libpthreadstubs,
>    withIntel ? lib.meta.availableOn stdenv.hostPlatform libpciaccess,
>    libpciaccess,
> -  withValgrind ? lib.meta.availableOn stdenv.hostPlatform valgrind-light,
> +  withValgrind ? lib.meta.availableOn stdenv.hostPlatform valgrind-light && !stdenv.cc.isClang,

Will be fixed by #329995

From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos: use a merged /usr layout
Date: Mon, 16 Nov 2026 18:04:04 +0000
Message-ID: <582670.rc4589522708@nixpkgs.nixlore.dev>
In-Reply-To: <582670.rc4584543578@nixpkgs.nixlore.dev>
References: <582670@nixpkgs.nixlore.dev> <582670.rc4584543578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582670#discussion_r4589522708
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -247,7 +247,6 @@ stdenv.mkDerivation (finalAttrs: {
>      ./0002-Change-usr-share-zoneinfo-to-etc-zoneinfo.patch
>      ./0003-add-rootprefix-to-lookup-dir-paths.patch
>      ./0004-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch
> -    ./0005-core-don-t-taint-on-unmerged-usr.patch

Hmm, everything else can also just go into staging-nixos then.

Yeah we can do that, I'll split it up. I think we also anyway need to wait for branch-off here.

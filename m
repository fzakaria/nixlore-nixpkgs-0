From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] net-snmp: fix darwin build
Date: Tue, 27 Jan 2026 23:09:51 +0000
Message-ID: <484297.rc2734196676@nixpkgs.nixlore.dev>
In-Reply-To: <484297.patch.1858025ca34e@nixpkgs.nixlore.dev>
References: <484297@nixpkgs.nixlore.dev> <484297.patch.1858025ca34e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484297#discussion_r2734196676
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/net-snmp/package.nix b/pkgs/by-name/ne/net-snmp/package.nix
> @@ -48,6 +48,12 @@ stdenv.mkDerivation rec {
>    ]
>    ++ lib.optional stdenv.hostPlatform.isLinux "--with-mnttab=/proc/mounts";
>  
> +  env.NIX_CFLAGS_COMPILE = toString (

Please link to upstream PR fixing the issue: https://github.com/net-snmp/net-snmp/pull/1053 so that we know when we can clean it up later.

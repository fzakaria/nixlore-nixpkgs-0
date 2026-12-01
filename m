From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot: fix loading plugins in doveadm
Date: Tue, 01 Dec 2026 13:42:41 +0000
Message-ID: <536678.rc4755019619@nixpkgs.nixlore.dev>
In-Reply-To: <536678.rc4730822490@nixpkgs.nixlore.dev>
References: <536678@nixpkgs.nixlore.dev> <536678.rc4730822490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536678#discussion_r4755019619
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dovecot/load-extended-modules.patch b/pkgs/by-name/do/dovecot/load-extended-modules.patch
> @@ -10,3 +10,17 @@ index e0a0a5b..a7fd725 100644
> [...]
> +ib/src/doveadm/doveadm-util.cndex e0a0a5b..a7fd725 100644
> +--- a/src/doveadm/doveadm-util.c
> ++++ b/src/doveadm/doveadm-util.c
> +@@ -19,6 +19,8 @@
> + #include <sys/stat.h>
> + #include <ctype.h>
> +
> ++#define DOVEADM_MODULEDIR "/run/current-system/sw/lib/dovecot/modules/doveadm"

Also, this is already being done: https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/do/dovecot/load-extended-modules.patch

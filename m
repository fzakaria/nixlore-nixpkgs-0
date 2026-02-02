From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sssd: 2.11.1 -> 2.12.0
Date: Mon, 02 Feb 2026 08:34:25 +0000
Message-ID: <485051.rc2753180649@nixpkgs.nixlore.dev>
In-Reply-To: <485051.rc2747139140@nixpkgs.nixlore.dev>
References: <485051@nixpkgs.nixlore.dev> <485051.rc2747139140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485051#discussion_r2753180649
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sssd/default.nix b/pkgs/os-specific/linux/sssd/default.nix
> @@ -64,30 +63,23 @@ let
> [...]
>      # Fix Kerberos Support version for PAC responder
> -    ./fix-kerberos-version.patch
> -
> -    (replaceVars ./fix-ldb-modules-path.patch {
> -      inherit ldb;
> -      out = null; # will be replaced in postPatch https://github.com/NixOS/nixpkgs/pull/446589#discussion_r2384899857
> -    })
> +    #./fix-kerberos-version.patch

Hello,

No, it’s intentional.
I left it in place to help resolve this issue more quickly.

Best Regards

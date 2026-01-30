From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sssd: 2.11.1 -> 2.12.0
Date: Fri, 30 Jan 2026 16:51:12 +0000
Message-ID: <485051.rc2747139140@nixpkgs.nixlore.dev>
In-Reply-To: <485051.patch.d1fd2eb69d69@nixpkgs.nixlore.dev>
References: <485051@nixpkgs.nixlore.dev> <485051.patch.d1fd2eb69d69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485051#discussion_r2747139140
X-GitHub-Login: bjornfor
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

Did you forget to remove this patch, and its reference in the Nix file?

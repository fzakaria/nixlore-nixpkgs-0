From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] python3Packages.python-ldap: 3.4.4 -> 3.4.5
Date: Sat, 11 Oct 2025 08:07:06 +0000
Message-ID: <450863.rc2422590139@nixpkgs.nixlore.dev>
In-Reply-To: <450863.patch.a753a94bd714@nixpkgs.nixlore.dev>
References: <450863@nixpkgs.nixlore.dev> <450863.patch.a753a94bd714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450863#discussion_r2422590139
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-ldap/default.nix b/pkgs/development/python-modules/python-ldap/default.nix
> @@ -1,9 +1,7 @@
>  {
>    lib,
> -  stdenv,

Still used on stable.

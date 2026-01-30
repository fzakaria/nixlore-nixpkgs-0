From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gettext: 0.26 -> 1.0
Date: Fri, 30 Jan 2026 05:40:04 +0000
Message-ID: <485233.rc2744713263@nixpkgs.nixlore.dev>
In-Reply-To: <485233.patch.e074c87f1263@nixpkgs.nixlore.dev>
References: <485233@nixpkgs.nixlore.dev> <485233.patch.e074c87f1263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485233#discussion_r2744713263
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gettext/default.nix b/pkgs/development/libraries/gettext/default.nix
> @@ -54,13 +54,13 @@ stdenv.mkDerivation rec {
>      # Fixing this requires replacing all the older copies of the problematic file with a new one.
>      #
>      # This is ugly, but it avoids requiring workarounds in every package using gettext and autoreconfPhase.
> -    declare -a oldFiles=($(tar tf gettext-tools/misc/archive.dir.tar | grep '^gettext-0\.[19].*/extern-inline.m4'))
> +    declare -a oldFiles=($(tar tf gettext-tools/autotools/archive.dir.tar | grep '^gettext-0\.[19].*/extern-inline.m4'))

https://gitweb.git.savannah.gnu.org/gitweb/?p=gettext.git;a=commit;h=26413ef170462bd4970a2a4aa31cebf3f54c3e7d

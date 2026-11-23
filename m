From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autoconf-archive: 2024.10.16 -> 2026.11.11
Date: Mon, 23 Nov 2026 15:47:05 +0000
Message-ID: <588896.rc4668152962@nixpkgs.nixlore.dev>
In-Reply-To: <588896.patch.53d6afea4452@nixpkgs.nixlore.dev>
References: <588896@nixpkgs.nixlore.dev> <588896.patch.53d6afea4452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588896#discussion_r4668152962
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autoconf-archive/package.nix b/pkgs/by-name/au/autoconf-archive/package.nix
> @@ -7,22 +7,13 @@
> [...]
>  
> -  patches = [
> -    # cherry-picked changes from
> -    # https://git.savannah.gnu.org/gitweb/?p=autoconf-archive.git;a=commit;h=fadde164479a926d6b56dd693ded2a4c36ed89f0
> -    # can be removed on next release
> -    ./0001-ax_check_gl.m4-properly-quote-m4_fatal.patch
> -    ./0002-ax_check_glx.m4-properly-quote-m4_fatal.patch
> -    ./0003-ax_switch_flags.m4-properly-quote-m4_fatal.patch

Present in new tag: https://github.com/autoconf-archive/autoconf-archive/commit/3a23daa3da0eb1a256fda631867e19345d5f6e3a

From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cygwin: add as a cross-compilation target, and get hello to build
Date: Mon, 22 Sep 2025 16:18:19 +0000
Message-ID: <444470.rc2369248441@nixpkgs.nixlore.dev>
In-Reply-To: <444470@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470#discussion_r2369248441
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libarchive/fix-cygwin-build.patch b/pkgs/by-name/li/libarchive/fix-cygwin-build.patch
> @@ -0,0 +1,64 @@
> [...]
> + inc_windows_files=no
> +-inc_cygwin_files=no
> + case "$host_os" in
> +   *mingw* ) inc_windows_files=yes ;;
> +-  *cygwin* | *msys*) inc_cygwin_files=yes ;;
> + esac
> + AM_CONDITIONAL([INC_WINDOWS_FILES], [test $inc_windows_files = yes])
> +-AM_CONDITIONAL([INC_CYGWIN_FILES], [test $inc_cygwin_files = yes])

oh lol, should this just be deleted upstream?

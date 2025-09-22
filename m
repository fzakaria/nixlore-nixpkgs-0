From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cygwin: add as a cross-compilation target, and get hello to build
Date: Mon, 22 Sep 2025 16:18:37 +0000
Message-ID: <444470.rc2369250006@nixpkgs.nixlore.dev>
In-Reply-To: <444470@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470#discussion_r2369250006
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libarchive/fix-cygwin-build.patch b/pkgs/by-name/li/libarchive/fix-cygwin-build.patch
> @@ -0,0 +1,64 @@
> [...]
> +
> + dnl Defines that are required for specific platforms (e.g. -D_POSIX_SOURCE, etc)
> + PLATFORMCPPFLAGS=
> +@@ -256,7 +253,7 @@
> +
> + # Set up defines needed before including any headers
> + case $host in
> +-  *mingw* | *cygwin* | *msys*  )

Meant to remove mingw?

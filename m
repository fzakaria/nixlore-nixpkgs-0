From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libfyaml: fixed building issues
Date: Tue, 12 May 2026 01:37:27 +0000
Message-ID: <515614.rc3223144597@nixpkgs.nixlore.dev>
In-Reply-To: <515614.rc3223055025@nixpkgs.nixlore.dev>
References: <515614@nixpkgs.nixlore.dev> <515614.rc3223055025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515614#discussion_r3223144597
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libfyaml/pthread-darwin.patch b/pkgs/by-name/li/libfyaml/pthread-darwin.patch
> @@ -0,0 +1,18 @@
> [...]
> + 	PTHREAD_LIBS="-lpthread"
> + fi
> +@@ -256,4 +257,4 @@
> + LIBM="$ac_cv_search_trunc"
> +-if test "x$LIBM" = "xno" || test "x$LIBM" = "xyes" ; then
> ++if test "x$LIBM" = "xno" || test "x$LIBM" = "xyes" || test "x$LIBM" = "xnone required" ; then
> + 	LIBM=""
> + fi

Yes. Right! Got lost hacking on this.

From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcl: fix cygwin build
Date: Thu, 19 Mar 2026 14:29:12 +0000
Message-ID: <495836.rc2960464657@nixpkgs.nixlore.dev>
In-Reply-To: <495836.patch.61934ea6abaa@nixpkgs.nixlore.dev>
References: <495836@nixpkgs.nixlore.dev> <495836.patch.61934ea6abaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495836#discussion_r2960464657
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/tcl/fix-cygwin-build.patch b/pkgs/development/interpreters/tcl/fix-cygwin-build.patch
> @@ -0,0 +1,79 @@
> +diff --git a/generic/tcl.h b/generic/tcl.h

I will try to get this upstream, but I'd like to get to the point where I can get cygwin native builds working, and this is currently blocking nix on cygwin.

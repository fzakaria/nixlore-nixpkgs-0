From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cygwin: add as a cross-compilation target, and get hello to build
Date: Mon, 22 Sep 2025 16:23:12 +0000
Message-ID: <444470.rc2369272609@nixpkgs.nixlore.dev>
In-Reply-To: <444470.rc2369163407@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev> <444470.rc2369163407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470#discussion_r2369272609
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/patches/default.nix b/pkgs/development/compilers/gcc/patches/default.nix
> @@ -223,3 +223,7 @@ in
>    }
>    .${majorVersion} or [ ]
>  )
> +
> +++ optional targetPlatform.isWindows [

It would be good to have this as a comment in the code, then. and maybe name the patch accordingly too. (e.g. `pre-libc-cxx-support.patch` or something)

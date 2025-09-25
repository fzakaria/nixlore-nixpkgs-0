From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cygwin: add as a cross-compilation target, and get hello to build
Date: Thu, 25 Sep 2025 11:32:53 +0000
Message-ID: <444470.rc2378784310@nixpkgs.nixlore.dev>
In-Reply-To: <444470.patch.e098bea39d9d@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev> <444470.patch.e098bea39d9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470#discussion_r2378784310
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/patches/default.nix b/pkgs/development/compilers/gcc/patches/default.nix
> @@ -223,3 +223,7 @@ in
>    }
>    .${majorVersion} or [ ]
>  )
> +
> +++ optionals targetPlatform.isCygwin [
> +  ./cygwin-fix-compilation-with-inhibit_libc.patch

Upstream?

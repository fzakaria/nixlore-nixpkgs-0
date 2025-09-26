From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cygwin: add as a cross-compilation target, and get hello to build
Date: Fri, 26 Sep 2025 16:24:53 +0000
Message-ID: <444470.rc2382881794@nixpkgs.nixlore.dev>
In-Reply-To: <444470.rc2378784310@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev> <444470.rc2378784310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470#discussion_r2382881794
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
> +++ optionals targetPlatform.isCygwin [
> +  ./cygwin-fix-compilation-with-inhibit_libc.patch

I would just phrase it as a question then :) 

> I have this problem. This is the patch I made as a workaround, but I am left wondering whether there is a better solution

Nothing wrong with that! You're just providing a provisional solution to make your question better!

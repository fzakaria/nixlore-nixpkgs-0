From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgccjit: Teach the embedded driver where binutils and libc are
Date: Fri, 06 Nov 2026 21:05:22 +0000
Message-ID: <584104.rc4497577180@nixpkgs.nixlore.dev>
In-Reply-To: <584104.patch.a9c3e0391ee6@nixpkgs.nixlore.dev>
References: <584104@nixpkgs.nixlore.dev> <584104.patch.a9c3e0391ee6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584104#discussion_r4497577180
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
> @@ -128,6 +129,53 @@ let
>          ++ lib.optional (targetPlatform.libc == "avrlibc") "--with-avrlibc"
>      );
>  
> +  # libgccjit links a copy of the gcc driver into libgccjit.so and runs it

This comment is extremely lengthy/wordy.

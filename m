From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gcc: fix powerpc-linux cross compilers; lib.systems: add ppc32 target
Date: Wed, 27 Aug 2025 15:46:55 +0000
Message-ID: <437113.rc2304423208@nixpkgs.nixlore.dev>
In-Reply-To: <437113.rc2301271811@nixpkgs.nixlore.dev>
References: <437113@nixpkgs.nixlore.dev> <437113.rc2301271811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437113#discussion_r2304423208
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/binary.nix b/pkgs/development/compilers/rust/binary.nix
> @@ -89,6 +89,7 @@ rec {
>          "armv7l-linux"
>          "i686-linux"
>          "loongarch64-linux"
> +        "powerpc-linux"

Yep, I think that's a typo.

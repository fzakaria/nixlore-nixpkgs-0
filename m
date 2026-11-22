From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-{tool,uefi-stub}: init at 1.2.0
Date: Sun, 22 Nov 2026 20:07:25 +0000
Message-ID: <496059.rc4659782505@nixpkgs.nixlore.dev>
In-Reply-To: <496059.rc4655804981@nixpkgs.nixlore.dev>
References: <496059@nixpkgs.nixlore.dev> <496059.rc4655804981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496059#discussion_r4659782505
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/binary.nix b/pkgs/development/compilers/rust/binary.nix
> @@ -125,7 +127,7 @@ rec {
>        ];
>        targetPlatforms = targetPlatformsWithHostTools ++ [
>          # Platforms without host tools from
> -        # https://doc.rust-lang.org/nightly/rustc/platform-support.html
> +        # https://doc.rust-lang.org/nightly/rustc/platform-support.html#tier-2-without-host-tools

This is in a separate commit: "rust: add x86_64-uefi target platform".  
I needed to add x86_64-uefi to one of the lists, and the links were not very helpful since they linked a page with multiple lists... so I improved it in that same commit.

If you still want I can drop the comment changes, or split that commit into another PR. I bundled it together to so it comes with a use case proving it works.

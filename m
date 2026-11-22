From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-{tool,uefi-stub}: init at 1.2.0
Date: Sun, 22 Nov 2026 00:44:24 +0000
Message-ID: <496059.rc4655804981@nixpkgs.nixlore.dev>
In-Reply-To: <496059.patch.8138553f2879@nixpkgs.nixlore.dev>
References: <496059@nixpkgs.nixlore.dev> <496059.patch.8138553f2879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496059#discussion_r4655804981
X-GitHub-Login: RaitoBezarius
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

Unrelated to this change.

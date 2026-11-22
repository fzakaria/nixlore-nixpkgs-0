From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-{tool,uefi-stub}: init at 1.2.0
Date: Sun, 22 Nov 2026 03:30:23 +0000
Message-ID: <496059.rc4656447639@nixpkgs.nixlore.dev>
In-Reply-To: <496059.rc4655804084@nixpkgs.nixlore.dev>
References: <496059@nixpkgs.nixlore.dev> <496059.rc4655804084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496059#discussion_r4656447639
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/binary.nix b/pkgs/development/compilers/rust/binary.nix
> @@ -97,7 +97,9 @@ rec {
>      passthru = rec {
>        targetPlatformsWithHostTools = [
>          # Platforms with host tools from
> -        # https://doc.rust-lang.org/nightly/rustc/platform-support.html
> +        # https://doc.rust-lang.org/nightly/rustc/platform-support.html#tier-1-with-host-tools
> +        # https://doc.rust-lang.org/nightly/rustc/platform-support.html#tier-2-with-host-tools
> +        "x86_64-darwin"

Also deprecated in nixpkgs.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kani: init at 0.68.0-unstable-2026-10-12
Date: Sun, 06 Dec 2026 22:44:20 +0000
Message-ID: <596902.rc4819257161@nixpkgs.nixlore.dev>
In-Reply-To: <596902.patch.8292415e1e64@nixpkgs.nixlore.dev>
References: <596902@nixpkgs.nixlore.dev> <596902.patch.8292415e1e64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596902#discussion_r4819257161
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kani/package.nix b/pkgs/by-name/ka/kani/package.nix
> @@ -0,0 +1,227 @@
> [...]
> +    rustc
> +    cargo
> +    ;
> +
> +  # What Kani's release bundle calls `toolchain/`: the rustc whose librustc_driver kani-compiler
> +  # links, its cargo, and the standard library sources that Kani recompiles with `-Z build-std`.
> +  # A rustup-style toolchain is one already.
> +  toolchain =

same here

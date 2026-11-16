From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rust: 1.99.1 -> 1.100.0
Date: Mon, 16 Nov 2026 12:58:43 +0000
Message-ID: <586088.rc4586007869@nixpkgs.nixlore.dev>
In-Reply-To: <586088.rc4564136794@nixpkgs.nixlore.dev>
References: <586088@nixpkgs.nixlore.dev> <586088.rc4564136794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586088#discussion_r4586007869
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -106,12 +106,6 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      );
>      RUSTDOCFLAGS = "-A rustdoc::broken-intra-doc-links";
> -  }
> -  // lib.optionalAttrs ((lib.versions.majorMinor rustc.version) == "1.99") {
> -    # https://github.com/rust-lang/rust/issues/161742
> -    # https://github.com/rust-lang/rust/issues/163272
> -    # Default in built rustc is patched, still need to override the one from the unpatched prebuilt binaries
> -    RUST_MIN_STACK = 17 * 1024 * 1024;

restored.

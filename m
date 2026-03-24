From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: set CARGO_BIN_EXE_<name> for integration tests
Date: Tue, 24 Mar 2026 19:29:23 +0000
Message-ID: <502752.rc2983825323@nixpkgs.nixlore.dev>
In-Reply-To: <502752.rc2983331574@nixpkgs.nixlore.dev>
References: <502752@nixpkgs.nixlore.dev> <502752.rc2983331574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502752#discussion_r2983825323
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-crate/test/default.nix b/pkgs/build-support/rust/build-rust-crate/test/default.nix
> @@ -425,6 +425,74 @@ rec {
> [...]
> +          expectedTestOutputs = [
> +            "test runs_binary ... ok"
> +          ];
> +        };
> +        rustBinTestsCargoBinExeAutoDetect = {
> +          # Auto-detected src/bin/*.rs binaries are discovered at build
> +          # time, so CARGO_BIN_EXE_<name> is set via an env-array prefix
> +          # on rustc rather than a derivation attr.

reworded :)

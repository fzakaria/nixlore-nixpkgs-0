From: "arthikek" <arthikek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage results in 0-byte Cargo.toml in vendored dependencies for pgvectorscale (Nix Store Corruption)
Date: Fri, 25 Jul 2025 12:52:52 +0000
Message-ID: <428298.c3117691353@nixpkgs.nixlore.dev>
In-Reply-To: <428298@nixpkgs.nixlore.dev>
References: <428298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428298#issuecomment-3117691353
X-GitHub-Login: arthikek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did this nix build .#psql_17/exts/pgvectorscale --repair
And some of the crates did indeed get fetched again.

Vendor source: /nix/store/b4xi0pq9cfk5q7dw7idvcb41slpvp7xn-cargo-vendor-dir

=== TESTING KEY PACKAGES ===
shlex-1.3.0 -> /nix/store/m2a7r5i890iyn565z8cfgbdcf5wbdlyg-shlex-1.3.0
  Cargo.toml: 1074 bytes
  ✅ Has content
cc-1.2.30 -> /nix/store/zvm7yvp3b8xiijv23gdxhswhr6mzibky-cc-1.2.30
  Cargo.toml: 1608 bytes
  ✅ Has content

=== SUMMARY ===
Total items in vendor dir: 310
Total symlinks (packages): 310
Working packages: 309
Broken packages: 1
Non-symlink items: 0

=== CORRUPTED PACKAGES LIST ===
Cargo.lock

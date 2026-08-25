From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] top-level/release.nix: use named constituents in aggregates
Date: Tue, 25 Aug 2026 16:51:16 +0000
Message-ID: <555622.c5413749579@nixpkgs.nixlore.dev>
In-Reply-To: <555622@nixpkgs.nixlore.dev>
References: <555622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555622#issuecomment-5413749579
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh, `nixos-unstable`

```
{UNKNOWN}: aggregate job ‘nixpkgs.unstable’ failed with the error: stdenvBootstrapTools.x86_64-unknown-linux-musl.build: does not exist
go.x86_64-linux: does not exist
tests.pkgs-lib.formats-tests.x86_64-linux: does not exist
firefox-unwrapped.x86_64-linux: does not exist
stdenvBootstrapTools.x86_64-unknown-linux-musl.test: does not exist
stdenvBootstrapTools.x86_64-unknown-linux-gnu.test: does not exist
tests.lib-tests.x86_64-linux: does not exist
metrics: does not exist
nix-info-tested.x86_64-linux: does not exist
cargo.x86_64-linux: does not exist
stdenvBootstrapTools.aarch64-unknown-linux-gnu.build: does not exist
stdenvBootstrapTools.arm64-apple-darwin.test: does not exist
stdenvBootstrapTools.aarch64-unknown-linux-musl.build: does not exist
pandoc.x86_64-linux: does not exist
nix.x86_64-linux: does not exist
tarball: does not exist
stdenv.x86_64-linux: does not exist
manual: does not exist
release-checks: does not exist
nixpkgs-review.x86_64-linux: does not exist
cachix.x86_64-linux: does not exist
devenv.x86_64-linux: does not exist
stdenvBootstrapTools.arm64-apple-darwin.build: does not exist
python3.x86_64-linux: does not exist
nix-info.x86_64-linux: does not exist
stdenvBootstrapTools.aarch64-unknown-linux-gnu.test: does not exist
stdenvBootstrapTools.i686-unknown-linux-gnu.build: does not exist
stdenvBootstrapTools.i686-unknown-linux-gnu.test: does not exist
linux.x86_64-linux: does not exist
stdenvBootstrapTools.aarch64-unknown-linux-musl.test: does not exist
stdenvBootstrapTools.x86_64-unknown-linux-gnu.build: does not exist
```

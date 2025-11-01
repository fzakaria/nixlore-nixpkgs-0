From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quickwit: 0.8.2 -> 0.8.2-unstable-2025-09-23
Date: Sat, 01 Nov 2025 21:44:21 +0000
Message-ID: <457642.patch.d23c47c0a059@nixpkgs.nixlore.dev>
In-Reply-To: <457642@nixpkgs.nixlore.dev>
References: <457642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457642/commits/d23c47c0a0598cdc17ec86f83270f934b2cfe680
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has switched to Rust 1.90, which is the current version on staging.

`rendezvous_hasher::tests::test_utils_sort_by_rendez_vous_hash`:
no longer fails, as they now account for the change to `Hash` for `IpAddr`.

`rate_limiter::tests::test_rate_limiter_acquire`:
continues to fail, but this test passes in their upstream CI,
so I assume this is simply a flaky test.
---
 pkgs/by-name/qu/quickwit/Cargo.lock  | 6725 +++++++++++++++++---------
 pkgs/by-name/qu/quickwit/package.nix |   25 +-
 2 files changed, 4375 insertions(+), 2375 deletions(-)

[nixlore: this patch is 312872 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/qu/quickwit/Cargo.lock b/pkgs/by-name/qu/quickwit/Cargo.lock
diff --git a/pkgs/by-name/qu/quickwit/package.nix b/pkgs/by-name/qu/quickwit/package.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/d23c47c0a0598cdc17ec86f83270f934b2cfe680.patch

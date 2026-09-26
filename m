From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/51] paperclip: 0.3.1-unstable-2026-10-03 -> 0.3.1-unstable-2026-10-22
Date: Sat, 26 Sep 2026 21:01:11 +0000
Message-ID: <567242.patch.73a01798757d@nixpkgs.nixlore.dev>
In-Reply-To: <567242@nixpkgs.nixlore.dev>
References: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242/commits/73a01798757d848157bbbcd087548827308bfbac
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move the draft packaging source to caniko/paperclip d45237efab0e. It
adds the authenticated user-controller deployment work, environment
overflow and the runnerd warm-recovery admission fix.

Refresh the retained runner Cargo.lock byte for byte from the source.
Regenerate pnpm-lock.yaml with the same patch-hash normalization, which
leaves the dependency resolution unchanged. Update the source and pnpm
dependency hashes.
---
 pkgs/by-name/pa/paperclip/Cargo.lock     |  202 +-
 pkgs/by-name/pa/paperclip/package.nix    |    8 +-
 pkgs/by-name/pa/paperclip/pnpm-lock.yaml | 3758 ++++++++++++----------
 3 files changed, 2206 insertions(+), 1762 deletions(-)

[nixlore: this patch is 333935 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/pa/paperclip/Cargo.lock b/pkgs/by-name/pa/paperclip/Cargo.lock
diff --git a/pkgs/by-name/pa/paperclip/package.nix b/pkgs/by-name/pa/paperclip/package.nix
diff --git a/pkgs/by-name/pa/paperclip/pnpm-lock.yaml b/pkgs/by-name/pa/paperclip/pnpm-lock.yaml

The whole patch: https://github.com/NixOS/nixpkgs/commit/73a01798757d848157bbbcd087548827308bfbac.patch

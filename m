From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] doc/release-notes: apply suggestions
Date: Thu, 15 Oct 2026 20:56:44 +0000
Message-ID: <574600.patch.c00d09043a25@nixpkgs.nixlore.dev>
In-Reply-To: <574600@nixpkgs.nixlore.dev>
References: <574600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574600/commits/c00d09043a253f02a24a53858cb6cf67a87bf7ba
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Anderson Torres <torres.anderson.85@protonmail.com>
---
 doc/release-notes/rl-2611.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 4d8de0da1c57..261177053d62 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -227,7 +227,7 @@
 
 - `gh-actions-cache` has been removed since its functionality has been integrated directly into `gh` (`gh cache`). See [upstream readme](https://github.com/actions/gh-actions-cache).
 
-- `nixos-rebuild list-generations` now obtains generation metadata from each generation's `nixos-version --json` output. For generations built before this change, the kernel version is reported as `Unknown` and specialisations are listed as empty, even when specialisations are present.
+- `nixos-rebuild list-generations` now obtains generations' metadata from their respective `nixos-version --json` outputs. For generations built before this change, the kernel version is reported as `Unknown` and specialisations are listed as empty, even when specialisations are present.
 
 - The OCaml-based Xen Store Daemon has been split off the `xen` package, and is now present in the `ocamlPackages.oxenstored` package.
 

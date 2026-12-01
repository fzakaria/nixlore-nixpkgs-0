From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] deno: skip happy eyeballs unit test
Date: Tue, 01 Dec 2026 13:17:32 +0000
Message-ID: <596101.patch.4ac3cbd4db23@nixpkgs.nixlore.dev>
In-Reply-To: <596101@nixpkgs.nixlore.dev>
References: <596101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596101/commits/4ac3cbd4db2324c27cb7a91a8b0dabda1f9a9b78
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Mynacol <git@mynacol.xyz>
(cherry picked from commit 51d3788b0811d52492af78749f5c67255ebbbc64)
---
 pkgs/by-name/de/deno/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/de/deno/package.nix b/pkgs/by-name/de/deno/package.nix
index 17241dee161f..467fc20fe80b 100644
--- a/pkgs/by-name/de/deno/package.nix
+++ b/pkgs/by-name/de/deno/package.nix
@@ -152,6 +152,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=node_unit_tests::net_test"
     "--skip=node_unit_tests::tls_test"
     "--skip=npm::lock_file_lock_write"
+    "--skip=happy_eyeballs::tests::test_parallel_second_wins"
 
     # GPU access
     "--skip=js_unit_tests::webgpu_test"

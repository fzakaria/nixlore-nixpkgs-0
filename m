From: "Matthias Ahouansou" <matthias@ahouansou.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-conduit: 0.10.16 -> 0.10.17
Date: Sun, 15 Nov 2026 11:31:35 +0000
Message-ID: <588559.patch.7bdf4593c007@nixpkgs.nixlore.dev>
In-Reply-To: <588559@nixpkgs.nixlore.dev>
References: <588559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588559/commits/7bdf4593c0070be8879c5ea823a6cbb8b169df6b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/famedly/conduit/-/compare/v0.10.16...v0.10.17
(cherry picked from commit 591043d4b8312051213717c31246f9cff033e424)
---
 pkgs/by-name/ma/matrix-conduit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/matrix-conduit/package.nix b/pkgs/by-name/ma/matrix-conduit/package.nix
index 0923f8afaf57..7da15fd5f32f 100644
--- a/pkgs/by-name/ma/matrix-conduit/package.nix
+++ b/pkgs/by-name/ma/matrix-conduit/package.nix
@@ -13,16 +13,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "matrix-conduit";
-  version = "0.10.16";
+  version = "0.10.17";
 
   src = fetchFromGitLab {
     owner = "famedly";
     repo = "conduit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9kTxYP6dtFcn2oZ2uxQqwwamZ9hEYwR0UGah9zw3v7s=";
+    hash = "sha256-PAMElavwXxI7XJoqTIrT2OFy3W9DS8Z5XoA0rFNzpUw=";
   };
 
-  cargoHash = "sha256-LQ/QazlmYmBiq5UX0AkMZZ3GKMFtOsoDaTxlV1DfzGc=";
+  cargoHash = "sha256-QSDqJSctJCpQ2HLe69IJBcXPum4CptIDJjgRkgTN8Og=";
 
   # Conduit enables rusqlite's bundled feature by default, but we'd rather use our copy of SQLite.
   preBuild = ''

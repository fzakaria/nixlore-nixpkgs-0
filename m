From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] indradb-server: fix version date
Date: Fri, 07 Aug 2026 01:26:18 +0000
Message-ID: <550063.patch.e3fa22b0f2f6@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/e3fa22b0f2f6528d7a71088720c376cba39d03b0
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/indradb/indradb/commit/06134dde5bb53eb1d2aaa52afdaf9ff3bf1aa674 was made at 2022-01-05
---
 pkgs/development/tools/database/indradb/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/database/indradb/default.nix b/pkgs/development/tools/database/indradb/default.nix
index 265d5fa301b5..250cc6188ee7 100644
--- a/pkgs/development/tools/database/indradb/default.nix
+++ b/pkgs/development/tools/database/indradb/default.nix
@@ -28,7 +28,7 @@ in
 {
   indradb-server = rustPlatform.buildRustPackage {
     pname = "indradb-server";
-    version = "unstable-2021-01-05";
+    version = "unstable-2022-01-05";
     inherit src meta;
 
     cargoHash = "sha256-wehQU0EOSkxQatoViqBJwgu4LG7NsbKjVZvKE6SoOFs=";

From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] indradb-{client,server}: fix version
Date: Tue, 08 Sep 2026 01:27:17 +0000
Message-ID: <561116.patch.bcc1e62dc2b9@nixpkgs.nixlore.dev>
In-Reply-To: <561116@nixpkgs.nixlore.dev>
References: <561116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561116/commits/bcc1e62dc2b99e09cde37ad4b3671154584a7470
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/database/indradb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/database/indradb/default.nix b/pkgs/development/tools/database/indradb/default.nix
index 265d5fa301b5..2ec0dc78538f 100644
--- a/pkgs/development/tools/database/indradb/default.nix
+++ b/pkgs/development/tools/database/indradb/default.nix
@@ -28,7 +28,7 @@ in
 {
   indradb-server = rustPlatform.buildRustPackage {
     pname = "indradb-server";
-    version = "unstable-2021-01-05";
+    version = "3.0.0-unstable-2021-01-05";
     inherit src meta;
 
     cargoHash = "sha256-wehQU0EOSkxQatoViqBJwgu4LG7NsbKjVZvKE6SoOFs=";
@@ -49,7 +49,7 @@ in
   };
   indradb-client = rustPlatform.buildRustPackage {
     pname = "indradb-client";
-    version = "unstable-2021-01-05";
+    version = "3.0.0-unstable-2021-01-05";
     inherit src meta;
 
     cargoHash = "sha256-wehQU0EOSkxQatoViqBJwgu4LG7NsbKjVZvKE6SoOFs=";

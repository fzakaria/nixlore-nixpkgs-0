From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] garage_2: 2.4.1 -> 2.5.0
Date: Mon, 26 Oct 2026 15:00:19 +0000
Message-ID: <579260.patch.9bfcbd12baa7@nixpkgs.nixlore.dev>
In-Reply-To: <579260@nixpkgs.nixlore.dev>
References: <579260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579260/commits/9bfcbd12baa792d74f7a91d24bf0981576477b8e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://git.deuxfleurs.fr/Deuxfleurs/garage/releases/tag/v2.5.0
(cherry picked from commit c2eef0e0ea8870e956484f1a64708f1c79debbea)
---
 pkgs/tools/filesystems/garage/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/filesystems/garage/default.nix b/pkgs/tools/filesystems/garage/default.nix
index 83247dab10ca..3f424754a547 100644
--- a/pkgs/tools/filesystems/garage/default.nix
+++ b/pkgs/tools/filesystems/garage/default.nix
@@ -123,9 +123,9 @@ rec {
   };
 
   garage_2 = generic {
-    version = "2.4.1";
-    hash = "sha256-+3w4R0IGxc7GCVW3t7Izt6Y5PVUjxHsdLrr74ckR9Mg=";
-    cargoHash = "sha256-G928EsavtEgxugLzpBGSbo2RMHLzu9PZf9r3GqU5J3E=";
+    version = "2.5.0";
+    hash = "sha256-5jWgH+hi0Ouqszapw00KOBHFjxlV/y4T7IB22IRaEHE=";
+    cargoHash = "sha256-xk1lMNnGp4qWK7BvgdUKIvc+cR5HDw0GFfV6q64yMso=";
   };
 
   garage = garage_1;

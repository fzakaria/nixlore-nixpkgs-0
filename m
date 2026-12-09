From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] josh: 26.08.28 -> 26.12.04
Date: Wed, 09 Dec 2026 21:13:39 +0000
Message-ID: <600025.patch.d778e30e49cd@nixpkgs.nixlore.dev>
In-Reply-To: <600025@nixpkgs.nixlore.dev>
References: <600025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600025/commits/d778e30e49cdef837aa07a367e3cda46d26f967d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/josh/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/jo/josh/package.nix b/pkgs/by-name/jo/josh/package.nix
index 26d14edc877a..45011e80d296 100644
--- a/pkgs/by-name/jo/josh/package.nix
+++ b/pkgs/by-name/jo/josh/package.nix
@@ -12,7 +12,7 @@
 }:
 
 let
-  version = "26.08.28";
+  version = "26.12.04";
 in
 
 rustPlatform.buildRustPackage {
@@ -23,10 +23,10 @@ rustPlatform.buildRustPackage {
     owner = "josh-project";
     repo = "josh";
     rev = "r${version}";
-    hash = "sha256-9n4SO275NK3ioQVOW+mhTLr9UXnjsmqxjYV2trmlOp4=";
+    hash = "sha256-SWIR6HYU7dU0eEYJXfcUo+x1bMHX6Ub8rhI2hE1kC9Q=";
   };
 
-  cargoHash = "sha256-rUL7GJmHTmOGAybSSoWFPeulDds/9GgYoEDg3nJ5O48=";
+  cargoHash = "sha256-hA25aFoE5905uS8gJctvK8gickXxrw/VoQNTSGwOpbQ=";
 
   nativeBuildInputs = [
     pkg-config

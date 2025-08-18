From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mongodb-tools: 100.10.0 -> 100.12.2
Date: Mon, 18 Aug 2025 12:43:16 +0000
Message-ID: <434725.patch.5e95cdf6ec24@nixpkgs.nixlore.dev>
In-Reply-To: <434725@nixpkgs.nixlore.dev>
References: <434725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434725/commits/5e95cdf6ec24c1c54bb4daa3ddb72d726430f71d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mongodb-tools/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/mongodb-tools/package.nix b/pkgs/by-name/mo/mongodb-tools/package.nix
index f45fbaf55695..75993eaadd6a 100644
--- a/pkgs/by-name/mo/mongodb-tools/package.nix
+++ b/pkgs/by-name/mo/mongodb-tools/package.nix
@@ -9,13 +9,13 @@
 
 buildGoModule rec {
   pname = "mongo-tools";
-  version = "100.10.0";
+  version = "100.12.2";
 
   src = fetchFromGitHub {
     owner = "mongodb";
     repo = "mongo-tools";
     rev = version;
-    sha256 = "sha256-9DUfPD6wrv65PLVtxAF21BZ/joWFVFk+cItt9m/1Nx8=";
+    sha256 = "sha256-OipYZUJFjOLxf37lsDJ+JUegnE+fiBXzEeP2LnNrZfc=";
   };
 
   vendorHash = null;

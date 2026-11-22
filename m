From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloudlog: 2.8.22 -> 2.9.0
Date: Sun, 22 Nov 2026 03:39:56 +0000
Message-ID: <591574.patch.978a0d0ccf47@nixpkgs.nixlore.dev>
In-Reply-To: <591574@nixpkgs.nixlore.dev>
References: <591574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591574/commits/978a0d0ccf47ec6b0006e16bcbdbc2424501f307
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloudlog/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/cloudlog/package.nix b/pkgs/by-name/cl/cloudlog/package.nix
index 9b98d761b59a..9e571166d1d3 100644
--- a/pkgs/by-name/cl/cloudlog/package.nix
+++ b/pkgs/by-name/cl/cloudlog/package.nix
@@ -9,13 +9,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "cloudlog";
-  version = "2.8.22";
+  version = "2.9.0";
 
   src = fetchFromGitHub {
     owner = "magicbug";
     repo = "Cloudlog";
     rev = version;
-    hash = "sha256-x40+h6tRfcp2YewPvzkHAZAj6jSLtcjiQyA73sBPugo=";
+    hash = "sha256-eD8sIf5gJd/5OfD1L0P4N1xvTI7YsSRyC4TJ5YyEdjM=";
   };
 
   postPatch = ''

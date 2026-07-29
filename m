From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mender-artifact: 4.3.0 -> 4.4.1
Date: Wed, 29 Jul 2026 14:07:12 +0000
Message-ID: <547096.patch.999febe7f6c0@nixpkgs.nixlore.dev>
In-Reply-To: <547096@nixpkgs.nixlore.dev>
References: <547096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547096/commits/999febe7f6c0ec2cf0a94e03422a2d899bca54eb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mender-artifact/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/mender-artifact/package.nix b/pkgs/by-name/me/mender-artifact/package.nix
index 23808acd7db2..f2bc365dd60e 100644
--- a/pkgs/by-name/me/mender-artifact/package.nix
+++ b/pkgs/by-name/me/mender-artifact/package.nix
@@ -9,13 +9,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "mender-artifact";
-  version = "4.3.0";
+  version = "4.4.1";
 
   src = fetchFromGitHub {
     owner = "mendersoftware";
     repo = "mender-artifact";
     tag = finalAttrs.version;
-    hash = "sha256-J1aOX3CSxkTnGnMGOa7bdhM/pPh5JIRxWkgr8bGRQFY=";
+    hash = "sha256-N2Q8jGuwqcawqypUu1ZZOZgbR8fT1PCwErk0CMFcllc=";
   };
 
   nativeBuildInputs = [

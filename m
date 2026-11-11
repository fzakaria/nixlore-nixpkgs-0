From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ldap-manager: 1.6.0 -> 1.8.1
Date: Wed, 11 Nov 2026 15:28:27 +0000
Message-ID: <586772.patch.fc792d9ff0e5@nixpkgs.nixlore.dev>
In-Reply-To: <586772@nixpkgs.nixlore.dev>
References: <586772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586772/commits/fc792d9ff0e514e6e1548a6ad41194aa37918d82
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ld/ldap-manager/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ld/ldap-manager/package.nix b/pkgs/by-name/ld/ldap-manager/package.nix
index fd0af39b2946..f3a9a6adf25a 100644
--- a/pkgs/by-name/ld/ldap-manager/package.nix
+++ b/pkgs/by-name/ld/ldap-manager/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "ldap-manager";
-  version = "1.6.0";
+  version = "1.8.1";
 
   src = fetchFromGitHub {
     owner = "netresearch";
     repo = "ldap-manager";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MqR4Dj/obMpUKGDMDwEi8kQMMFQXVBPjDBby5t7RfAk=";
+    hash = "sha256-xkIu/NdpSGheCNfd5Ba09ODxXQ3NcKgLeqsCtl2vc9A=";
   };
 
-  vendorHash = "sha256-ZM2MjG3roOl4PFiBuo9F8cTTVWt1ZHuNmaZFvpH804c=";
+  vendorHash = "sha256-+RjnWUjGSItVgOhEKsDRZ7FsOKqsZw4NXaYFrE03yso=";
 
   excludedPackages = [
     "internal/e2e"

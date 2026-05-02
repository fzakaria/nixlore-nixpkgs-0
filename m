From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thedesk: 25.3.1 -> 25.4.0
Date: Sat, 02 May 2026 11:00:15 +0000
Message-ID: <515829.patch.977dea41702b@nixpkgs.nixlore.dev>
In-Reply-To: <515829@nixpkgs.nixlore.dev>
References: <515829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515829/commits/977dea41702bfbecbf928e68d45b24456af0853b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thedesk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/th/thedesk/package.nix b/pkgs/by-name/th/thedesk/package.nix
index 0a0a25024fe0..8fce33592f55 100644
--- a/pkgs/by-name/th/thedesk/package.nix
+++ b/pkgs/by-name/th/thedesk/package.nix
@@ -17,11 +17,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "thedesk";
-  version = "25.3.1";
+  version = "25.4.0";
 
   src = fetchurl {
     url = "https://github.com/cutls/thedesk-next/releases/download/v${finalAttrs.version}/thedesk-next_${finalAttrs.version}_amd64.deb";
-    hash = "sha256-DNZVHSd9dG4h6lv0PoUUaBaA/ijJJtX8d9Qy5iPdLoc=";
+    hash = "sha256-O+rsTZpm70KuGcCxAt7G75vIZseF03repNOxzoczr24=";
   };
 
   nativeBuildInputs = [

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sitelen-seli-kiwen: 1.8.1 -> 2.0
Date: Fri, 13 Feb 2026 03:36:30 +0000
Message-ID: <489996.patch.90d3f43edabe@nixpkgs.nixlore.dev>
In-Reply-To: <489996@nixpkgs.nixlore.dev>
References: <489996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489996/commits/90d3f43edabe3a2ed87becbb43c1be3235cd99c6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sitelen-seli-kiwen/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/sitelen-seli-kiwen/package.nix b/pkgs/by-name/si/sitelen-seli-kiwen/package.nix
index 6e7eb83c0476..69bcc7727dfc 100644
--- a/pkgs/by-name/si/sitelen-seli-kiwen/package.nix
+++ b/pkgs/by-name/si/sitelen-seli-kiwen/package.nix
@@ -7,12 +7,12 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "sitelen-seli-kiwen";
-  version = "1.8.1";
+  version = "2.0";
 
   src = fetchzip {
     url = "https://github.com/kreativekorp/sitelen-seli-kiwen/releases/download/${finalAttrs.version}/sitelenselikiwen.zip";
     stripRoot = false;
-    hash = "sha256-FqhUsA+q3ZLfJRMxi47rz3FOWnm1pfXxWnM1c8HQ7NY=";
+    hash = "sha256-Ku4+ETI5nXobavjuOnXPuvLHsH3gGsdHOUdv90afADM=";
   };
 
   installPhase = ''

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libresplit: 0-unstable-2025-12-08 -> 0-unstable-2025-12-12
Date: Mon, 15 Dec 2025 23:12:19 +0000
Message-ID: <471177.patch.21ad4f9912f0@nixpkgs.nixlore.dev>
In-Reply-To: <471177@nixpkgs.nixlore.dev>
References: <471177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471177/commits/21ad4f9912f00b023d210a576eaaf19897f7b656
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libresplit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libresplit/package.nix b/pkgs/by-name/li/libresplit/package.nix
index 2b7a598bdf87..0022cf0b6607 100644
--- a/pkgs/by-name/li/libresplit/package.nix
+++ b/pkgs/by-name/li/libresplit/package.nix
@@ -14,13 +14,13 @@
 
 gcc15Stdenv.mkDerivation {
   pname = "libresplit";
-  version = "0-unstable-2025-12-08";
+  version = "0-unstable-2025-12-12";
 
   src = fetchFromGitHub {
     owner = "LibreSplit";
     repo = "LibreSplit";
-    rev = "38263d7f33cc2b26261f354090102deeeeb6f268";
-    hash = "sha256-33j5+6IBbEjXW17ZpbkYkLTO0411iZDGXLAK/5SKa+4=";
+    rev = "0d1e3f5feab571cccf761b1c1391ee7f50b5f101";
+    hash = "sha256-7XmvwYlqqn/IxR0eCLhkfrsY4omjICe6S2LCn55Sqgk=";
   };
 
   nativeBuildInputs = [

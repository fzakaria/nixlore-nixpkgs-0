From: "Justin Chen" <42143810+StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reversal-icon-theme: 0-unstable-2023-05-13 -> 0-unstable-2025-11-14
Date: Mon, 12 Jan 2026 15:39:54 +0000
Message-ID: <479393.patch.73a23ee63856@nixpkgs.nixlore.dev>
In-Reply-To: <479393@nixpkgs.nixlore.dev>
References: <479393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479393/commits/73a23ee638564abe0f4e35892f59f703c13fffd0
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reversal-icon-theme/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/reversal-icon-theme/package.nix b/pkgs/by-name/re/reversal-icon-theme/package.nix
index 20b293771e6d..489910d2f1d0 100644
--- a/pkgs/by-name/re/reversal-icon-theme/package.nix
+++ b/pkgs/by-name/re/reversal-icon-theme/package.nix
@@ -33,13 +33,13 @@ lib.checkListOfEnum "${pname}: color variants"
   stdenvNoCC.mkDerivation
   {
     inherit pname;
-    version = "0-unstable-2023-05-13";
+    version = "0-unstable-2025-11-14";
 
     src = fetchFromGitHub {
       owner = "yeyushengfan258";
       repo = "reversal-icon-theme";
-      rev = "bdae2ea365731b25a869fc2c8c6a1fb849eaf5b2";
-      hash = "sha256-Cd+1ggyS+Y2Sk8w5zifc4IFOwbFrbjL6S6awES/W0EE=";
+      rev = "26b97f00640cd9eaeb8f196eda3a8d298158a08f";
+      hash = "sha256-ahnp25wTCTrOtJUbAIv7vvVC2am+idEokoRomRe5aKU=";
     };
 
     nativeBuildInputs = [

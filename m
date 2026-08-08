From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rfc: 2.0.0 -> 2.0.1
Date: Sat, 08 Aug 2026 05:57:11 +0000
Message-ID: <550396.patch.3d420c408ad5@nixpkgs.nixlore.dev>
In-Reply-To: <550396@nixpkgs.nixlore.dev>
References: <550396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550396/commits/3d420c408ad51c165f07291ea5cfcdbee4dab1a7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rf/rfc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rf/rfc/package.nix b/pkgs/by-name/rf/rfc/package.nix
index 92bc84f0683e..5b790875dc93 100644
--- a/pkgs/by-name/rf/rfc/package.nix
+++ b/pkgs/by-name/rf/rfc/package.nix
@@ -9,13 +9,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "rfc";
-  version = "2.0.0";
+  version = "2.0.1";
 
   src = fetchFromGitHub {
     owner = "bfontaine";
     repo = "rfc";
     rev = "v${version}";
-    hash = "sha256-g6JUdN58Q5630Qb1kijWtReGCq1o5FBE4SWifL6lirI=";
+    hash = "sha256-DAkcVokr/qaEhKU5YJ9qFpw02da6r0ZFRs9p1fYd2jA=";
   };
 
   nativeBuildInputs = [

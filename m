From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] domination: 1.3.5 -> 1.3.6
Date: Tue, 13 Oct 2026 09:00:38 +0000
Message-ID: <573535.patch.c5c53dbe5856@nixpkgs.nixlore.dev>
In-Reply-To: <573535@nixpkgs.nixlore.dev>
References: <573535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573535/commits/c5c53dbe5856bcbb38e3bbdffa3c94b7cb6f318e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 17e3a5ea3b34def3331a82584f99b9b8a9845ace)
---
 pkgs/by-name/do/domination/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/do/domination/package.nix b/pkgs/by-name/do/domination/package.nix
index c20b07542e65..a9d7869eeb09 100644
--- a/pkgs/by-name/do/domination/package.nix
+++ b/pkgs/by-name/do/domination/package.nix
@@ -30,7 +30,7 @@ let
 in
 stdenv.mkDerivation {
   pname = "domination";
-  version = "1.3.5";
+  version = "1.3.6";
 
   # The .zip releases do not contain the build.xml file
   src = fetchsvn {
@@ -40,8 +40,8 @@ stdenv.mkDerivation {
     # https://sourceforge.net/p/domination/code/HEAD/tree/Domination/ChangeLog.txt
     # Alternatively, look for revs like "changelog update",
     # "new version x.y.z info on website", or "website update for x.y.z".
-    rev = "2778";
-    hash = "sha256-OsCpSL/0QgaaUAzoyPPrAlJixRlqsLJu2D8FkEuo0Ak=";
+    rev = "2844";
+    hash = "sha256-CsZp8keaouNUngryhITd5nmy7GbpxiPW7aJR3WMBEw4=";
   };
 
   nativeBuildInputs = [

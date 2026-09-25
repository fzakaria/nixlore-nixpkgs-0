From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/19] regionset: fix homepage
Date: Fri, 25 Sep 2026 22:34:03 +0000
Message-ID: <566993.patch.26b96f313882@nixpkgs.nixlore.dev>
In-Reply-To: <566993@nixpkgs.nixlore.dev>
References: <566993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566993/commits/26b96f3138829980a8f51adb7c91fd7d329c6fb3
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/regionset/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/regionset/package.nix b/pkgs/by-name/re/regionset/package.nix
index 1c366fde1e2e..07044ed00997 100644
--- a/pkgs/by-name/re/regionset/package.nix
+++ b/pkgs/by-name/re/regionset/package.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation {
 
   meta = {
     inherit version;
-    homepage = "http://linvdr.org/projects/regionset/";
+    homepage = "https://manpages.debian.org/trixie/regionset/regionset.8.en.html";
     description = "Tool for changing the region code setting of DVD players";
     mainProgram = "regionset";
     license = lib.licenses.gpl2Plus;

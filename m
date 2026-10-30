From: "Ingo Reitz" <9l@9lo.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] powersupply: postmarketos -> nura
Date: Fri, 30 Oct 2026 10:27:56 +0000
Message-ID: <580913.patch.b5ab7abba07d@nixpkgs.nixlore.dev>
In-Reply-To: <580913@nixpkgs.nixlore.dev>
References: <580913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580913/commits/b5ab7abba07d4f5fd40777bbea51347ef98ed979
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/powersupply/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/po/powersupply/package.nix b/pkgs/by-name/po/powersupply/package.nix
index 4fd96d3ca4fa..f0ecd37d3ee8 100644
--- a/pkgs/by-name/po/powersupply/package.nix
+++ b/pkgs/by-name/po/powersupply/package.nix
@@ -19,8 +19,8 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   pyproject = false;
 
   src = fetchFromGitLab {
-    domain = "gitlab.postmarketos.org";
-    owner = "postmarketOS";
+    domain = "gitlab.nura.eco";
+    owner = "nura";
     repo = "powersupply";
     rev = finalAttrs.version;
     hash = "sha256-i0AZfxYWj8ct2jiXl2GnCGMU3xBSRRny4H0G/5Qs14Y=";
@@ -52,7 +52,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   meta = {
     description = "Graphical app to display power status of mobile Linux platforms";
-    homepage = "https://gitlab.postmarketos.org/postmarketOS/powersupply";
+    homepage = "https://gitlab.nura.eco/nura/powersupply";
     license = lib.licenses.mit;
     mainProgram = "powersupply";
     platforms = lib.platforms.linux;

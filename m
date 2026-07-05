From: "Diego" <diego@strebel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oscar: fix meta.mainProgram
Date: Sun, 05 Jul 2026 18:46:03 +0000
Message-ID: <538748.patch.63c37bb2205c@nixpkgs.nixlore.dev>
In-Reply-To: <538748@nixpkgs.nixlore.dev>
References: <538748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538748/commits/63c37bb2205c8c1dbc06bcce45cc0c37e2ea4252
X-GitHub-Login: dstremur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/oscar/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/os/oscar/package.nix b/pkgs/by-name/os/oscar/package.nix
index 185f845776c9..9be67c2949f4 100644
--- a/pkgs/by-name/os/oscar/package.nix
+++ b/pkgs/by-name/os/oscar/package.nix
@@ -62,7 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     homepage = "https://www.sleepfiles.com/OSCAR/";
     description = "Software for reviewing and exploring data produced by CPAP and related machines used in the treatment of sleep apnea";
-    mainProgram = "OSCAR";
+    mainProgram = "OSCAR20";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
       roconnor

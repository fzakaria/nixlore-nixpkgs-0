From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] cdist: fix homepage
Date: Sun, 20 Sep 2026 03:09:35 +0000
Message-ID: <565116.patch.8f2892ed8066@nixpkgs.nixlore.dev>
In-Reply-To: <565116@nixpkgs.nixlore.dev>
References: <565116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565116/commits/8f2892ed8066d40f074dcd1834263c40b3ce2e1c
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cd/cdist/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cd/cdist/package.nix b/pkgs/by-name/cd/cdist/package.nix
index b877f383572e..6da2bdf4608e 100644
--- a/pkgs/by-name/cd/cdist/package.nix
+++ b/pkgs/by-name/cd/cdist/package.nix
@@ -59,7 +59,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   meta = {
     description = "Minimalistic configuration management system";
-    homepage = "https://www.sdi.st";
+    homepage = "https://www.cdi.st";
     changelog = "https://code.ungleich.ch/ungleich-public/cdist/src/tag/${finalAttrs.version}/docs/changelog";
 
     # Mostly. There are still couple types that are gpl3-only.

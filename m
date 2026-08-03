From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] calculix-ccx: update meta.homepage
Date: Mon, 03 Aug 2026 05:05:17 +0000
Message-ID: <548677.patch.9c0fe95f1a4b@nixpkgs.nixlore.dev>
In-Reply-To: <548677@nixpkgs.nixlore.dev>
References: <548677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548677/commits/9c0fe95f1a4b477d2e3b69ec99c1a5bced5e3b75
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/calculix-ccx/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/calculix-ccx/package.nix b/pkgs/by-name/ca/calculix-ccx/package.nix
index bba9c672ce6a..359217ed3fdd 100644
--- a/pkgs/by-name/ca/calculix-ccx/package.nix
+++ b/pkgs/by-name/ca/calculix-ccx/package.nix
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    homepage = "http://www.calculix.de";
+    homepage = "https://www.calculix.de";
     description = "Three-dimensional structural finite element program";
     mainProgram = "ccx";
     license = lib.licenses.gpl2Plus;

From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.svgdigitizer: move astropy relaxed dep comment
Date: Sun, 15 Nov 2026 19:20:15 +0000
Message-ID: <588709.patch.d75b7a8cd59a@nixpkgs.nixlore.dev>
In-Reply-To: <588709@nixpkgs.nixlore.dev>
References: <588709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588709/commits/d75b7a8cd59a56354fa246bdfc9f7ec01c04fca1
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/svgdigitizer/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/svgdigitizer/default.nix b/pkgs/development/python-modules/svgdigitizer/default.nix
index 08a7345b8b53..a1715324a45b 100644
--- a/pkgs/development/python-modules/svgdigitizer/default.nix
+++ b/pkgs/development/python-modules/svgdigitizer/default.nix
@@ -42,8 +42,8 @@ buildPythonPackage (finalAttrs: {
     setuptools
   ];
 
-  # https://github.com/echemdb/svgdigitizer/issues/298
   pythonRelaxDeps = [
+    # https://github.com/echemdb/svgdigitizer/issues/298
     "astropy"
   ];
 

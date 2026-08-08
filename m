From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.euporie: relax imagesize
Date: Sat, 08 Aug 2026 23:20:04 +0000
Message-ID: <550639.patch.eccf11767ed0@nixpkgs.nixlore.dev>
In-Reply-To: <550639@nixpkgs.nixlore.dev>
References: <550639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550639/commits/eccf11767ed007311e5d0db8e3085afc3d74ec9c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/euporie/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/euporie/default.nix b/pkgs/development/python-modules/euporie/default.nix
index feabf817bf00..63382991d858 100644
--- a/pkgs/development/python-modules/euporie/default.nix
+++ b/pkgs/development/python-modules/euporie/default.nix
@@ -59,6 +59,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   pythonRelaxDeps = [
+    "imagesize"
     "markdown-it-py"
     "mdit-py-plugins"
     "platformdirs"

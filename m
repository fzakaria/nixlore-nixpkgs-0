From: "Issai" <69121493+TheLimifiedLime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kde-material-you-colors: 1.10.1 -> 2.0.2
Date: Sat, 14 Feb 2026 02:57:54 +0000
Message-ID: <490280.patch.ba978bc12014@nixpkgs.nixlore.dev>
In-Reply-To: <490280@nixpkgs.nixlore.dev>
References: <490280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490280/commits/ba978bc12014f4f5ab07368d94273139b940d647
X-GitHub-Login: TheLimifiedLime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/kde-material-you-colors/default.nix        | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/kde-material-you-colors/default.nix b/pkgs/development/python-modules/kde-material-you-colors/default.nix
index 88a3d7b2397e..6d7289051550 100644
--- a/pkgs/development/python-modules/kde-material-you-colors/default.nix
+++ b/pkgs/development/python-modules/kde-material-you-colors/default.nix
@@ -8,6 +8,8 @@
   numpy,
   pillow,
   materialyoucolor,
+  python-magic,
+  pywal16,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -28,6 +30,8 @@ buildPythonPackage (finalAttrs: {
     numpy
     pillow
     materialyoucolor
+    python-magic
+    pywal16
   ];
 
   pythonImportsCheck = [ "kde_material_you_colors" ];

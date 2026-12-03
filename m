From: "Issai H" <git@issai.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kde-material-you-colors: 2.2.0 -> 2.3.0
Date: Thu, 03 Dec 2026 17:35:05 +0000
Message-ID: <597129.patch.3000a954f50b@nixpkgs.nixlore.dev>
In-Reply-To: <597129@nixpkgs.nixlore.dev>
References: <597129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597129/commits/3000a954f50bec3844dad2d46b9ba8d8f32ba2f4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4d8f9c2d1846f10704df9069ca42529663641af6)
---
 pkgs/by-name/kd/kde-material-you-colors/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/kd/kde-material-you-colors/package.nix b/pkgs/by-name/kd/kde-material-you-colors/package.nix
index c4bbbcb575f7..bd407c9b90c1 100644
--- a/pkgs/by-name/kd/kde-material-you-colors/package.nix
+++ b/pkgs/by-name/kd/kde-material-you-colors/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonPackage (finalAttrs: {
   pname = "kde-material-you-colors";
-  version = "2.2.0";
+  version = "2.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "luisbocanegra";
     repo = "kde-material-you-colors";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sN7u3jePevJnTHhQL6eAYKU2AD2QNW7VYuEHLN5RsK8=";
+    hash = "sha256-B0KlFbuiELrZnFoVZ7gBv5xZkd77DfpdXiHlSdQ1bgw=";
   };
 
   patches = [
@@ -28,6 +28,7 @@ python3.pkgs.buildPythonPackage (finalAttrs: {
     materialyoucolor
     python-magic
     pywal16
+    pygobject3
   ];
 
   postInstall = ''

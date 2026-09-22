From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.panasonic-viera: 0.4.4 -> 0.4.6
Date: Tue, 22 Sep 2026 18:02:36 +0000
Message-ID: <565960.patch.b0c006cc083c@nixpkgs.nixlore.dev>
In-Reply-To: <565960@nixpkgs.nixlore.dev>
References: <565960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565960/commits/b0c006cc083c6b0355986bdbc6a2ef8c29124fbd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/panasonic-viera/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/panasonic-viera/default.nix b/pkgs/development/python-modules/panasonic-viera/default.nix
index e74aa63b06eb..9c850961bc71 100644
--- a/pkgs/development/python-modules/panasonic-viera/default.nix
+++ b/pkgs/development/python-modules/panasonic-viera/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "panasonic-viera";
-  version = "0.4.4";
+  version = "0.4.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "florianholzapfel";
     repo = "panasonic-viera";
     tag = version;
-    hash = "sha256-f/FLM6xoJwRZwq8Q6uf9W+fJN96wE6HvJozaNVmORtg=";
+    hash = "sha256-AJivKcZPe9kb8pZlb/c4u5406EbLkznQiEYu7C9Y37U=";
   };
 
   build-system = [ poetry-core ];

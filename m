From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.labelbox: 7.17.0 -> 7.18.0
Date: Mon, 07 Dec 2026 14:38:18 +0000
Message-ID: <598784.patch.71f04e01dd44@nixpkgs.nixlore.dev>
In-Reply-To: <598784@nixpkgs.nixlore.dev>
References: <598784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598784/commits/71f04e01dd440fc0950a7645adfb5424b5c4e2a7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/labelbox/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/labelbox/default.nix b/pkgs/development/python-modules/labelbox/default.nix
index 2e1da1f5ef85..86b039295ccc 100644
--- a/pkgs/development/python-modules/labelbox/default.nix
+++ b/pkgs/development/python-modules/labelbox/default.nix
@@ -31,14 +31,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "labelbox";
-  version = "7.17.0";
+  version = "7.18.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Labelbox";
     repo = "labelbox-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GGzB/Ik9jS1JjRXCvc3sURKnMKqwb6aqhGR6yHxnegE=";
+    hash = "sha256-TjQk+1COHWfyT4th/Lyj3OIwfCfjwlMX1e8eb5x8Yu8=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/libs/labelbox";

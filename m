From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.giturlparse: 0.16.0 -> 0.17.0
Date: Wed, 02 Dec 2026 12:21:31 +0000
Message-ID: <596579.patch.a2bd375c69e2@nixpkgs.nixlore.dev>
In-Reply-To: <596579@nixpkgs.nixlore.dev>
References: <596579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596579/commits/a2bd375c69e22acf3234dbed0b1e80ea38a055d6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/giturlparse/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/giturlparse/default.nix b/pkgs/development/python-modules/giturlparse/default.nix
index 8832292e5b6a..5ecae156e5a9 100644
--- a/pkgs/development/python-modules/giturlparse/default.nix
+++ b/pkgs/development/python-modules/giturlparse/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "giturlparse";
-  version = "0.16.0";
+  version = "0.17.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nephila";
     repo = "giturlparse";
     tag = finalAttrs.version;
-    hash = "sha256-EzybKpff9u4axubSbFR/knSVYtOoz7Ls9rAjMohWP8k=";
+    hash = "sha256-pWOQxsxdzz7qPETfpyMKSbpzEWEFv5m4m2K7OtdcX1o=";
   };
 
   build-system = [ setuptools ];

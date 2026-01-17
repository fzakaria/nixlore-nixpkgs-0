From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.yourdfpy: 0.0.58 -> 0.0.59
Date: Sat, 17 Jan 2026 10:03:54 +0000
Message-ID: <480972.patch.33d57d5183d4@nixpkgs.nixlore.dev>
In-Reply-To: <480972@nixpkgs.nixlore.dev>
References: <480972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480972/commits/33d57d5183d43a2c4cbd911143a15ab270a30e11
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/yourdfpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/yourdfpy/default.nix b/pkgs/development/python-modules/yourdfpy/default.nix
index 5647a170f037..fa770f6a243e 100644
--- a/pkgs/development/python-modules/yourdfpy/default.nix
+++ b/pkgs/development/python-modules/yourdfpy/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage rec {
   pname = "yourdfpy";
-  version = "0.0.58";
+  version = "0.0.59";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "clemense";
     repo = "yourdfpy";
     tag = "v${version}";
-    hash = "sha256-Wi4QcgTOf/1nXWssFtlyRxql8Jg1nNKjEGkWuP+w73g=";
+    hash = "sha256-9GSDD/RjLGlmuncyH97TqKZrPU8WpmbSKGT7sDKy9FA=";
   };
 
   build-system = [

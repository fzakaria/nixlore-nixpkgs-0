From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.marantz-rs232: 2.1.1 -> 2.2.0
Date: Thu, 03 Dec 2026 21:25:10 +0000
Message-ID: <597216.patch.8dea8f7dd55f@nixpkgs.nixlore.dev>
In-Reply-To: <597216@nixpkgs.nixlore.dev>
References: <597216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597216/commits/8dea8f7dd55f24f96acf3e39a82d744e6f7ca205
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/marantz-rs232/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/marantz-rs232/default.nix b/pkgs/development/python-modules/marantz-rs232/default.nix
index 982168122d12..ed7c7a31dcac 100644
--- a/pkgs/development/python-modules/marantz-rs232/default.nix
+++ b/pkgs/development/python-modules/marantz-rs232/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "marantz-rs232";
-  version = "2.1.1";
+  version = "2.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "marantz-rs232";
     tag = finalAttrs.version;
-    hash = "sha256-t/3TQNvwwqwWkcKC3lEmM9iJK6vjJ5WgqvP1fbC82vI=";
+    hash = "sha256-DZywA/cbPXpdARJ3c2umy1Kmhu8g5Uq1aSumMGlZxSA=";
   };
 
   postPatch = ''

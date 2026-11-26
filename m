From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiovitesy: 1.4.8 -> 1.4.9
Date: Thu, 26 Nov 2026 19:58:48 +0000
Message-ID: <593805.patch.47d8aa5dea99@nixpkgs.nixlore.dev>
In-Reply-To: <593805@nixpkgs.nixlore.dev>
References: <593805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593805/commits/47d8aa5dea994cedb8a032ca6418f7fa901560e1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiovitesy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiovitesy/default.nix b/pkgs/development/python-modules/aiovitesy/default.nix
index 4ae67dccb0a9..4ecdb4e58a85 100644
--- a/pkgs/development/python-modules/aiovitesy/default.nix
+++ b/pkgs/development/python-modules/aiovitesy/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiovitesy";
-  version = "1.4.8";
+  version = "1.4.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "chemelli74";
     repo = "aiovitesy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hmxNjZSxBLy+qFnQenuWFb4dvygicbU1s6mybY9J6Zw=";
+    hash = "sha256-1okeOjjC2zC9AkUt4A6Stke2smqDNaPVNX241+ubBF0=";
   };
 
   postPatch = ''

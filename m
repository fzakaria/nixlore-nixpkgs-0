From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.yaramod: 4.8.0 -> 4.8.1
Date: Thu, 23 Jul 2026 14:02:17 +0000
Message-ID: <544867.patch.1c7c0315d45f@nixpkgs.nixlore.dev>
In-Reply-To: <544867@nixpkgs.nixlore.dev>
References: <544867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544867/commits/1c7c0315d45f00b6311b7df89d381c453de0b5ba
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/yaramod/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/yaramod/default.nix b/pkgs/development/python-modules/yaramod/default.nix
index 15032cd2d09f..b0e209f6dd69 100644
--- a/pkgs/development/python-modules/yaramod/default.nix
+++ b/pkgs/development/python-modules/yaramod/default.nix
@@ -21,14 +21,14 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "yaramod";
-  version = "4.8.0";
+  version = "4.8.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "avast";
     repo = "yaramod";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TSq+5qwENCcmTEqKB7rlE4qzpRYhsH9uC6W+tcDQ2AE=";
+    hash = "sha256-SwIq8qeMA3e7H/h+8srj7wM/f2BvI5sVgQzxgcDWy6o=";
   };
 
   postPatch = ''

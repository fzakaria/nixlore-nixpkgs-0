From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.prophet: 1.3.0 -> 1.5.0
Date: Sun, 09 Aug 2026 19:53:37 +0000
Message-ID: <550886.patch.0f308c1a48a2@nixpkgs.nixlore.dev>
In-Reply-To: <550886@nixpkgs.nixlore.dev>
References: <550886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550886/commits/0f308c1a48a27029c41f059971be31cbb6665733
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/prophet/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/prophet/default.nix b/pkgs/development/python-modules/prophet/default.nix
index d12564bae9b1..0cfa235f0392 100644
--- a/pkgs/development/python-modules/prophet/default.nix
+++ b/pkgs/development/python-modules/prophet/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "prophet";
-  version = "1.3.0";
+  version = "1.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "facebook";
     repo = "prophet";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Bu+ztg6sj1jh2iair6v1CdbF0Fi4b+h8yLzB3xTMD3Y=";
+    hash = "sha256-nKrElwUf9HH+qJr6tUjeEUtU/CnSuT05NA6BVxbFvIQ=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/python";

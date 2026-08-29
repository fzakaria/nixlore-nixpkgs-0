From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yutto: 2.3.0 -> 2.3.1
Date: Sat, 29 Aug 2026 09:53:40 +0000
Message-ID: <557651.patch.e9efe19daa40@nixpkgs.nixlore.dev>
In-Reply-To: <557651@nixpkgs.nixlore.dev>
References: <557651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557651/commits/e9efe19daa40d10e70138788f2bd8a3bf5115f32
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yu/yutto/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/yu/yutto/package.nix b/pkgs/by-name/yu/yutto/package.nix
index d22191ee9366..fa4675023135 100644
--- a/pkgs/by-name/yu/yutto/package.nix
+++ b/pkgs/by-name/yu/yutto/package.nix
@@ -8,7 +8,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "yutto";
-  version = "2.3.0";
+  version = "2.3.1";
   pyproject = true;
 
   pythonRelaxDeps = true;
@@ -17,7 +17,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "yutto-dev";
     repo = "yutto";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1k4VqnOKozlPrSebVp0vdaJI/Ra+v7akV6zLZMYMJ88=";
+    hash = "sha256-TofIXOqeUbIL8iW3SnEspQlSsr21YbDl/dFPzgPFmKo=";
   };
 
   cargoRoot = "rust";
@@ -29,7 +29,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       src
       cargoRoot
       ;
-    hash = "sha256-9KJlEaOLKVNTz+OsiX3p7Bbv1wFzoi6UaLKksrXMbdw=";
+    hash = "sha256-qiLjCAUrRe8vm0uZuToA1AbfJjF/Yhs1V+lUC6hLNCM=";
   };
 
   build-system = with rustPlatform; [

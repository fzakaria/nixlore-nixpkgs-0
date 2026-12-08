From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qwen-code: 0.28.7 -> 0.29.6
Date: Tue, 08 Dec 2026 05:07:47 +0000
Message-ID: <599067.patch.fb33dd6ee838@nixpkgs.nixlore.dev>
In-Reply-To: <599067@nixpkgs.nixlore.dev>
References: <599067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599067/commits/fb33dd6ee83811c5029d9593972b5591d58a3abd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qw/qwen-code/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/qw/qwen-code/package.nix b/pkgs/by-name/qw/qwen-code/package.nix
index c65db08df434..4db7d7fe322a 100644
--- a/pkgs/by-name/qw/qwen-code/package.nix
+++ b/pkgs/by-name/qw/qwen-code/package.nix
@@ -70,13 +70,13 @@ let
 in
 buildNpmPackage (finalAttrs: {
   pname = "qwen-code";
-  version = "0.28.7";
+  version = "0.29.6";
 
   src = fetchFromGitHub {
     owner = "QwenLM";
     repo = "qwen-code";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-N4SEnjb7iMFQLTjauuG2yxwq3ZRAaOCZHZQTaja6bAs=";
+    hash = "sha256-Q9Zh/Er3XV9JHqKfe23z2f0RgDvOlS5zrYbV6E9ajRk=";
   };
 
   npmDeps = null;
@@ -88,7 +88,7 @@ buildNpmPackage (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-JfbT9fvvhrqu7DZtBTtk666/SeslPr7IgNysv0c4Tvk=";
+    hash = "sha256-N41kGoEZ/q/NeOBZzql7EsCUmMrW0LSlG7i4HQH2FUA=";
   };
   npmConfigHook = pnpmConfigHook;
   dontNpmPrune = true;

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qwen-code: 0.27.4 -> 0.28.7
Date: Sat, 28 Nov 2026 07:57:25 +0000
Message-ID: <594487.patch.a44e312432ef@nixpkgs.nixlore.dev>
In-Reply-To: <594487@nixpkgs.nixlore.dev>
References: <594487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594487/commits/a44e312432ef65e6f22953c66538d8ba7a3e5f4e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qw/qwen-code/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/qw/qwen-code/package.nix b/pkgs/by-name/qw/qwen-code/package.nix
index d97ee13e813d..c65db08df434 100644
--- a/pkgs/by-name/qw/qwen-code/package.nix
+++ b/pkgs/by-name/qw/qwen-code/package.nix
@@ -70,13 +70,13 @@ let
 in
 buildNpmPackage (finalAttrs: {
   pname = "qwen-code";
-  version = "0.27.4";
+  version = "0.28.7";
 
   src = fetchFromGitHub {
     owner = "QwenLM";
     repo = "qwen-code";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lmwmzLEu7SS3eHBxSdVefo9KYLZRrL8uFn2VfbktnTA=";
+    hash = "sha256-N4SEnjb7iMFQLTjauuG2yxwq3ZRAaOCZHZQTaja6bAs=";
   };
 
   npmDeps = null;
@@ -88,7 +88,7 @@ buildNpmPackage (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-Hd+HddouueF007Iez+gexpfJVPGL2PxM+2s/rVbnRx0=";
+    hash = "sha256-JfbT9fvvhrqu7DZtBTtk666/SeslPr7IgNysv0c4Tvk=";
   };
   npmConfigHook = pnpmConfigHook;
   dontNpmPrune = true;

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.toothbrush-card: 0.38.0 -> 0.39.0
Date: Mon, 23 Nov 2026 01:31:59 +0000
Message-ID: <591930.patch.9845304c1306@nixpkgs.nixlore.dev>
In-Reply-To: <591930@nixpkgs.nixlore.dev>
References: <591930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591930/commits/9845304c130636fd542162c9427fe710bf4317b0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-lovelace-modules/toothbrush-card/package.nix     | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/toothbrush-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/toothbrush-card/package.nix
index ec356d2f12eb..e5c7f90c9c4a 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/toothbrush-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/toothbrush-card/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "toothbrush-card";
-  version = "0.38.0";
+  version = "0.39.0";
 
   src = fetchFromGitHub {
     owner = "mtheli";
     repo = "toothbrush-card";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7ypkuluP8YqnPQXQPf0COoMGLFaEz2/YfWVnldJPTVI=";
+    hash = "sha256-w2+s41KRQQtHYmoePyX1sILlLYioPv5AT+ivVWg7hl0=";
   };
 
-  npmDepsHash = "sha256-kZRFsH2Lu16T5zsRYe51nt3Exq3zPHfTtan4IfoNBy4=";
+  npmDepsHash = "sha256-png+Asj6YEXeES400j+LMhfwP0s2FK3AmaOL95czXew=";
 
   postPatch = ''
     # do not embed build time

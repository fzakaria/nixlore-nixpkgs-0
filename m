From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.flower-card: 2026.11.3 -> 2026.11.4
Date: Wed, 25 Nov 2026 12:29:51 +0000
Message-ID: <593031.patch.5e43d3b7751e@nixpkgs.nixlore.dev>
In-Reply-To: <593031@nixpkgs.nixlore.dev>
References: <593031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593031/commits/5e43d3b7751e2cc013c1e29222d486e48befbbf2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 58fc877b9a71946b8851fead6945b80df0817d4c)
---
 .../custom-lovelace-modules/flower-card/package.nix         | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/flower-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/flower-card/package.nix
index 5b127c57e706..30cba04306d4 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/flower-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/flower-card/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "flower-card";
-  version = "2026.11.3";
+  version = "2026.11.4";
 
   src = fetchFromGitHub {
     owner = "olen";
     repo = "lovelace-flower-card";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8ovGUlshUNHuY5uUd4iN47JwrKSrLSisStNxjHUKq4k=";
+    hash = "sha256-mIiV00hPzpxF0YaXtXTRI1bujB8+I/+a8dKQSl2VP5Y=";
   };
 
-  npmDepsHash = "sha256-o/kKWJ4nLxezC5L6ismfQlolVtwoYF2Lim8h5wGLHO4=";
+  npmDepsHash = "sha256-tCoKpEg7Mo3G79q1WYYO9hZwLrtH2qxxJr+uEfixd2Q=";
 
   installPhase = ''
     runHook preInstall

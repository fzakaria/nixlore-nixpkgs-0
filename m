From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.flower-card: 2026.11.4 -> 2026.12.0
Date: Sat, 05 Dec 2026 08:12:11 +0000
Message-ID: <597840.patch.6d5552032f98@nixpkgs.nixlore.dev>
In-Reply-To: <597840@nixpkgs.nixlore.dev>
References: <597840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597840/commits/6d5552032f98a7ee418860003a30083e225bf128
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-lovelace-modules/flower-card/package.nix         | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/flower-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/flower-card/package.nix
index 30cba04306d4..2c587c40a6bb 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/flower-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/flower-card/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "flower-card";
-  version = "2026.11.4";
+  version = "2026.12.0";
 
   src = fetchFromGitHub {
     owner = "olen";
     repo = "lovelace-flower-card";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mIiV00hPzpxF0YaXtXTRI1bujB8+I/+a8dKQSl2VP5Y=";
+    hash = "sha256-KZX9cb5+Kbt38w6Rqw4y2Qpr1lADuk/19UNGMhVlOJs=";
   };
 
-  npmDepsHash = "sha256-tCoKpEg7Mo3G79q1WYYO9hZwLrtH2qxxJr+uEfixd2Q=";
+  npmDepsHash = "sha256-FUmFHmIlmAE/6PT7iFFQotEMdYEvjQ7UE5Ig4+xo3Lc=";
 
   installPhase = ''
     runHook preInstall

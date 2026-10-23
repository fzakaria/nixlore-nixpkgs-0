From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/31] home-assistant-custom-lovelace-modules.button-card: 7.0.1 -> 7.1.0-dev.2
Date: Fri, 23 Oct 2026 20:24:39 +0000
Message-ID: <578029.patch.c75c02f7ef0a@nixpkgs.nixlore.dev>
In-Reply-To: <578029@nixpkgs.nixlore.dev>
References: <578029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578029/commits/c75c02f7ef0a0c22d5e6007dcc296ab755336e98
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/custom-cards/button-card/compare/v7.0.1...v7.1.0-dev.2

Changelog: https://github.com/custom-cards/button-card/blob/v7.1.0-dev.2/CHANGELOG.md
---
 .../custom-lovelace-modules/button-card/package.nix         | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/button-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/button-card/package.nix
index 04d8c935ec25..b6f05c9f16f3 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/button-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/button-card/package.nix
@@ -10,18 +10,18 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "button-card";
-  version = "7.0.1";
+  version = "7.1.0-dev.2";
 
   src = fetchFromGitHub {
     owner = "custom-cards";
     repo = "button-card";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UJ9DzoT0XAWTxUXtnfOrpd0MQihBw9LY7QI0TXEbUNk=";
+    hash = "sha256-Qq45D/rsYG3uNCLFW4qZbGMbYQHhqan4evkCf7LSTio=";
   };
 
   offlineCache = fetchYarnDeps {
     inherit (finalAttrs) src;
-    hash = "sha256-zbuurXlIz13zCAMKOl+/VvsVHrDscNkweZG1eiqrnUM=";
+    hash = "sha256-di+vFgqbtBDRbevvFLcbUrraTfzgesKIsA08Hp0owcc=";
   };
 
   nativeBuildInputs = [

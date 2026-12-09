From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.tankerkoenig-card: 1.10.0 -> 1.11.0
Date: Wed, 09 Dec 2026 14:04:11 +0000
Message-ID: <599845.patch.f3d0fb66f665@nixpkgs.nixlore.dev>
In-Reply-To: <599845@nixpkgs.nixlore.dev>
References: <599845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599845/commits/f3d0fb66f6651887f9e610fbc436a9181277e97f
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/timmaurice/lovelace-tankerkoenig-card/compare/1.10.0...1.11.0

Changelog: https://github.com/timmaurice/lovelace-tankerkoenig-card/releases/tag/1.11.0
---
 .../custom-lovelace-modules/tankerkoenig-card/package.nix   | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/tankerkoenig-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/tankerkoenig-card/package.nix
index 61e2b6914fa1..e5a1c540ba50 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/tankerkoenig-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/tankerkoenig-card/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "tankerkoenig-card";
-  version = "1.10.0";
+  version = "1.11.0";
 
   src = fetchFromGitHub {
     owner = "timmaurice";
     repo = "lovelace-tankerkoenig-card";
     tag = finalAttrs.version;
-    hash = "sha256-WCu6+ibD2/Mtw5yGUZNhadJRJgCTMLEEMY6VZkBRNY4=";
+    hash = "sha256-dj54kaZSJMSPP9GkCtkCVqWPNAAX0V7btnb1cGBT3Vs=";
   };
 
-  npmDepsHash = "sha256-IdtQOGleGRhg6ww7wp85m4YclyILfjskMMOTrxqwtWs=";
+  npmDepsHash = "sha256-ZqoC3Y3j3VYzRR+M8t1aX1LlpaiYkX0pm2pm8ZGJP0o=";
 
   installPhase = ''
     runHook preInstall

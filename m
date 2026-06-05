From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/18] home-assistant-custom-lovelace-modules.meshcore-card: 0.3.5 -> 1.0.0
Date: Fri, 05 Jun 2026 21:16:24 +0000
Message-ID: <528587.patch.605041f1af94@nixpkgs.nixlore.dev>
In-Reply-To: <528587@nixpkgs.nixlore.dev>
References: <528587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528587/commits/605041f1af94c1a97a21e2fa979a7e4680f89068
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jpettitt/meshcore-card/compare/v0.3.5...v1.0.0

Changelog: https://github.com/jpettitt/meshcore-card/releases/tag/v1.0.0
---
 .../custom-lovelace-modules/meshcore-card/package.nix       | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/meshcore-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/meshcore-card/package.nix
index fab17e122838..f8db118c5c75 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/meshcore-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/meshcore-card/package.nix
@@ -7,17 +7,17 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "meshcore-card";
-  version = "0.3.5";
+  version = "1.0.0";
   strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "jpettitt";
     repo = "meshcore-card";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XfqtCGSDrfkNIqWuH8Y8DLacJf9x7iaZXDiKDWdqzhw=";
+    hash = "sha256-B2W3B8cd9OrTOxLEWUV8Aercektfwh7/Ik3/U/Lwz48=";
   };
 
-  npmDepsHash = "sha256-KgG6PGSGw9zCOPboZjo/gpAs2OwLg3LRl3rqenIvTG8=";
+  npmDepsHash = "sha256-/CtYdDFo8Sbq3FEm6ND8b/CNcfsUgoT23F6RVfYtYDg=";
 
   installPhase = ''
     runHook preInstall

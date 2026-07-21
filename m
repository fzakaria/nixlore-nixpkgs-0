From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/40] home-assistant-custom-lovelace-modules.horizon-card: 1.5.0 -> 1.5.3
Date: Tue, 21 Jul 2026 19:10:04 +0000
Message-ID: <544312.patch.9bb81748f821@nixpkgs.nixlore.dev>
In-Reply-To: <544312@nixpkgs.nixlore.dev>
References: <544312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544312/commits/9bb81748f821cd550fa3c6be6a5bd7d1d10365e9
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rejuvenate/lovelace-horizon-card/compare/v1.5.0...v1.5.3

Changelog: https://github.com/rejuvenate/lovelace-horizon-card/releases/tag/v1.5.3
---
 .../custom-lovelace-modules/horizon-card/package.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/horizon-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/horizon-card/package.nix
index 26e707d2ca36..bdc2ff905538 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/horizon-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/horizon-card/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "horizon-card";
-  version = "1.5.0";
+  version = "1.5.3";
 
   src = fetchFromGitHub {
     owner = "rejuvenate";
     repo = "lovelace-horizon-card";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pUZoraOD4jLxun/I3OkIgcy45es3a0Sdh5GTEG2oNK4=";
+    hash = "sha256-n8UNL5kSwLz1ncGranmbGyIC5mIKGIV2F3cEF0PSwnU=";
   };
 
   patches = [

From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-lovelace-modules.horizon-card: 1.4.5 -> 1.5.0
Date: Tue, 14 Jul 2026 23:07:20 +0000
Message-ID: <541988.patch.4081e2d17946@nixpkgs.nixlore.dev>
In-Reply-To: <541988@nixpkgs.nixlore.dev>
References: <541988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541988/commits/4081e2d179462879a81aea78b5ac58736a784316
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rejuvenate/lovelace-horizon-card/compare/v1.4.5...v1.5.0

Changelog: https://github.com/rejuvenate/lovelace-horizon-card/releases/tag/v1.5.0
---
 .../custom-lovelace-modules/horizon-card/package.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/horizon-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/horizon-card/package.nix
index 615335c38064..26e707d2ca36 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/horizon-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/horizon-card/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "horizon-card";
-  version = "1.4.5";
+  version = "1.5.0";
 
   src = fetchFromGitHub {
     owner = "rejuvenate";
     repo = "lovelace-horizon-card";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3HYAo5BRnWmI8OWrWmA1V1ctPC1zlcFLAFuSfsDhtjo=";
+    hash = "sha256-pUZoraOD4jLxun/I3OkIgcy45es3a0Sdh5GTEG2oNK4=";
   };
 
   patches = [

From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] headplane: 0.7.0 -> 0.7.1
Date: Fri, 11 Sep 2026 15:07:18 +0000
Message-ID: <562321.patch.f38cbbb15781@nixpkgs.nixlore.dev>
In-Reply-To: <562321@nixpkgs.nixlore.dev>
References: <562321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562321/commits/f38cbbb15781a0cc2ba04fcde39841badcb04794
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tale/headplane/compare/v0.7.0...v0.7.1

Changelog: https://github.com/tale/headplane/releases/tag/v0.7.1
---
 pkgs/by-name/he/headplane/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/he/headplane/package.nix b/pkgs/by-name/he/headplane/package.nix
index 4e844e82b10b..004e2362a78c 100644
--- a/pkgs/by-name/he/headplane/package.nix
+++ b/pkgs/by-name/he/headplane/package.nix
@@ -13,14 +13,14 @@
 }:
 let
   pname = "headplane";
-  version = "0.7.0";
-  goVendorHash = "sha256-MvrqKMD+A+qBZmzQv+T9920U5uJop+pjfJpZdm2ZqEA=";
-  pnpmDepsHash = "sha256-OBerkCnB/QL5HGYp2kehzFYEIKSuqpBt0dTFHIypc00=";
+  version = "0.7.1";
+  goVendorHash = "sha256-Q5lRDbx7bg3WsrF+ukVPl7rTSJcqKFhYM9lWtqfiIw4=";
+  pnpmDepsHash = "sha256-2W/BTqarSlTMKIByB106xsyitRtK2bIeWeVKe2P96j8=";
   src = fetchFromGitHub {
     owner = "tale";
     repo = "headplane";
     tag = "v${version}";
-    hash = "sha256-UMAGsrG2xfpgWlsDhf4aWJKoOrUbruucDNOhCJcYmQQ=";
+    hash = "sha256-hRM+TTAKUxonJF3YHHvz9fpZeRo1kUpe7gHVyZy6sDc=";
   };
 
   headplaneSshWasm = buildGoModule {
@@ -111,7 +111,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Feature-complete Web UI for Headscale";
     homepage = "https://github.com/tale/headplane";
-    changelog = "https://github.com/tale/headplane/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/tale/headplane/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       igor-ramazanov

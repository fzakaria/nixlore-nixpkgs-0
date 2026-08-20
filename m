From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-tools: 2026.1 -> 2026.2
Date: Thu, 20 Aug 2026 15:02:00 +0000
Message-ID: <554715.patch.1626a2e09773@nixpkgs.nixlore.dev>
In-Reply-To: <554715@nixpkgs.nixlore.dev>
References: <554715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554715/commits/1626a2e097732de39347c05f2f84396ef442eaa1
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dominikh/go-tools/compare/2026.1...2026.2
Changelog: https://github.com/dominikh/go-tools/releases/tag/2026.2
---
 pkgs/by-name/go/go-tools/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/go/go-tools/package.nix b/pkgs/by-name/go/go-tools/package.nix
index e6ec28e93449..43f71b50178b 100644
--- a/pkgs/by-name/go/go-tools/package.nix
+++ b/pkgs/by-name/go/go-tools/package.nix
@@ -6,21 +6,22 @@
 
 buildGoModule (finalAttrs: {
   pname = "go-tools";
-  version = "2026.1";
+  version = "2026.2";
 
   src = fetchFromGitHub {
     owner = "dominikh";
     repo = "go-tools";
-    rev = finalAttrs.version;
-    sha256 = "sha256-cj/pHKwp7eGuOO1zhv5bFmuPHgsFytktLQmihhdYkfY=";
+    tag = finalAttrs.version;
+    sha256 = "sha256-VAiruj8dpN2LnJ8+V4YRpkht0Igl7teakqqickBxiWs=";
   };
 
-  vendorHash = "sha256-Wu8+e0r0bkztLbxekbHktoKjg6c8q7ls5APSEdO8CKs=";
+  vendorHash = "sha256-3no4wPqFG0RfSsWB0z8EYxeoZ30t+Zf7ZayzFCLEm2A=";
 
   excludedPackages = [ "website" ];
 
   meta = {
     description = "Collection of tools and libraries for working with Go code, including linters and static analysis";
+    changelog = "https://github.com/dominikh/go-tools/releases/tag/${finalAttrs.src.tag}";
     homepage = "https://staticcheck.io";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [

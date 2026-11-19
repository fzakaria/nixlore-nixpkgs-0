From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vuls: 0.42.0 -> 0.43.0
Date: Thu, 19 Nov 2026 12:41:03 +0000
Message-ID: <590442.patch.25e12a8b57ae@nixpkgs.nixlore.dev>
In-Reply-To: <590442@nixpkgs.nixlore.dev>
References: <590442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590442/commits/25e12a8b57ae7e82c9d080ee3fbec38e2d95496b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/future-architect/vuls/blob/refs/tags/v0.43.0/CHANGELOG.md
---
 pkgs/by-name/vu/vuls/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/vu/vuls/package.nix b/pkgs/by-name/vu/vuls/package.nix
index bf05c87a451c..b958a11ceef9 100644
--- a/pkgs/by-name/vu/vuls/package.nix
+++ b/pkgs/by-name/vu/vuls/package.nix
@@ -1,22 +1,22 @@
 {
   lib,
-  buildGo126Module,
+  buildGo127Module,
   fetchFromGitHub,
 }:
 
-buildGo126Module (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "vuls";
-  version = "0.42.0";
+  version = "0.43.0";
 
   src = fetchFromGitHub {
     owner = "future-architect";
     repo = "vuls";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RLA2TH9Ewy1Tr4JT0Ya9GKCb/tKrdWecY1Csj1olUgY=";
+    hash = "sha256-I8tSCqKnVwCkAHRaLYLI4MX+jQR94iQVfCTYhBtm28w=";
     fetchSubmodules = true;
   };
 
-  vendorHash = "sha256-1fngQuwYGKGJXValuOfpN6MGBYmc99ljrU4Zhd/xUD8=";
+  vendorHash = "sha256-xYmMtO04N1tMXBOrd67WRpfDQSr+GXYyQfhTMQCX4YA=";
 
   # The vendored `github.com/aquasecurity/trivy` 0.74 imports `encoding/json/v2`.
   # Go 1.26 has this package only with `GOEXPERIMENT=jsonv2`, and trivy 0.74

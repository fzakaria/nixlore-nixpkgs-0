From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edgetx: 2.11.3 -> 2.11.5
Date: Sat, 18 Jul 2026 09:45:11 +0000
Message-ID: <543176.patch.7d137d5b4f08@nixpkgs.nixlore.dev>
In-Reply-To: <543176@nixpkgs.nixlore.dev>
References: <543176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543176/commits/7d137d5b4f0863913a334ca61cc9a048595b5ec1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 303bd08c8bb60b7d3bdc384e1d5435bb9e02eec2)
---
 pkgs/by-name/ed/edgetx/package.nix | 4 ++--
 pkgs/by-name/ed/edgetx/targets.nix | 2 ++
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ed/edgetx/package.nix b/pkgs/by-name/ed/edgetx/package.nix
index 5205b6d8a56c..c2add5e435ef 100644
--- a/pkgs/by-name/ed/edgetx/package.nix
+++ b/pkgs/by-name/ed/edgetx/package.nix
@@ -47,14 +47,14 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "edgetx";
-  version = "2.11.3";
+  version = "2.11.5";
 
   src = fetchFromGitHub {
     owner = "EdgeTX";
     repo = "edgetx";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-vlJsfebTWhdh6HDpUEA1QJJSVGMlcL49XFwIx4A9zHs=";
+    hash = "sha256-M0NiHvYZD1Qw2VYRV+TKMI0qTfF5MBdTxsBZRMMrnnk=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/ed/edgetx/targets.nix b/pkgs/by-name/ed/edgetx/targets.nix
index 3e988ffb2ce9..6dfec5ba715e 100644
--- a/pkgs/by-name/ed/edgetx/targets.nix
+++ b/pkgs/by-name/ed/edgetx/targets.nix
@@ -30,6 +30,7 @@
   "xlites"
   "nv14"
   "el18"
+  "pa01"
   "pl18"
   "pl18ev"
   "pl18u"
@@ -44,5 +45,6 @@
   "t20v2"
   "tx16s"
   "f16"
+  "v14"
   "v16"
 ]

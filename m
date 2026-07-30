From: "Noah Markert" <RamReso@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flyway: 13.0.0 -> 13.1.0
Date: Thu, 30 Jul 2026 10:51:08 +0000
Message-ID: <547368.patch.602f1e4b6e36@nixpkgs.nixlore.dev>
In-Reply-To: <547368@nixpkgs.nixlore.dev>
References: <547368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547368/commits/602f1e4b6e365f995147f9d82c0e5b5298b67a0d
X-GitHub-Login: RamReso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/flyway/flyway/compare/flyway-13.0.0...flyway-13.1.0

Changelog: https://documentation.red-gate.com/fd/release-notes-for-flyway-engine-179732572.html
---
 pkgs/by-name/fl/flyway/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/flyway/package.nix b/pkgs/by-name/fl/flyway/package.nix
index 420996791b33..d26bfa855f20 100644
--- a/pkgs/by-name/fl/flyway/package.nix
+++ b/pkgs/by-name/fl/flyway/package.nix
@@ -9,10 +9,10 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "flyway";
-  version = "13.0.0";
+  version = "13.1.0";
   src = fetchurl {
     url = "https://github.com/flyway/flyway/releases/download/flyway-${finalAttrs.version}/flyway-commandline-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-uVbvjvfEw+JqTicfB3N2a+Cxm6fJRptOJm4C8oZ15ao=";
+    sha256 = "sha256-5DhMlTdrhFBXOGekrv8dW+xrN5N2iponVjMxuWCm8HA=";
   };
   nativeBuildInputs = [ makeWrapper ];
   dontBuild = true;

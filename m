From: "Noah Markert" <RamReso@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flyway: 13.1.0 -> 13.2.0
Date: Thu, 06 Aug 2026 13:49:49 +0000
Message-ID: <549883.patch.068c12df690f@nixpkgs.nixlore.dev>
In-Reply-To: <549883@nixpkgs.nixlore.dev>
References: <549883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549883/commits/068c12df690f31b797ef243ad53f931085bd59d7
X-GitHub-Login: RamReso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/flyway/flyway/compare/flyway-13.1.0...flyway-13.2.0

Changelog: https://documentation.red-gate.com/fd/release-notes-for-flyway-engine-179732572.html
---
 pkgs/by-name/fl/flyway/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/flyway/package.nix b/pkgs/by-name/fl/flyway/package.nix
index d26bfa855f20..457323807f22 100644
--- a/pkgs/by-name/fl/flyway/package.nix
+++ b/pkgs/by-name/fl/flyway/package.nix
@@ -9,10 +9,10 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "flyway";
-  version = "13.1.0";
+  version = "13.2.0";
   src = fetchurl {
     url = "https://github.com/flyway/flyway/releases/download/flyway-${finalAttrs.version}/flyway-commandline-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-5DhMlTdrhFBXOGekrv8dW+xrN5N2iponVjMxuWCm8HA=";
+    sha256 = "sha256-uEZCZtG4YzTBcEPvG9T9YbALbQnNfU4HFeS6MAaD2kM=";
   };
   nativeBuildInputs = [ makeWrapper ];
   dontBuild = true;

From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zls_0_16: 0.16.0 -> 0.16.1
Date: Sun, 18 Oct 2026 20:50:34 +0000
Message-ID: <575748.patch.3d13164fda3b@nixpkgs.nixlore.dev>
In-Reply-To: <575748@nixpkgs.nixlore.dev>
References: <575748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575748/commits/3d13164fda3bb1bb958d6114c965b83767b9ae16
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/zigtools/zls/releases/tag/0.16.1
Diff: https://github.com/zigtools/zls/compare/0.16.0...0.16.1
(cherry picked from commit ea832b0e2ca6ea17cd5f5e0340862ce214dace8b)
---
 pkgs/development/tools/zls/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/zls/default.nix b/pkgs/development/tools/zls/default.nix
index c11969c66225..17ef99ff0ea5 100644
--- a/pkgs/development/tools/zls/default.nix
+++ b/pkgs/development/tools/zls/default.nix
@@ -70,14 +70,14 @@ lib.mapAttrs (_: extension: stdenv.mkDerivation (lib.extends common extension))
   };
 
   zls_0_16 = finalAttrs: {
-    version = "0.16.0";
+    version = "0.16.1";
 
     src = fetchFromGitHub {
       owner = "zigtools";
       repo = "zls";
       tag = finalAttrs.version;
       fetchSubmodules = true;
-      hash = "sha256-k0xWObsw9K12BKfK+UB5TieWDFEFfBQhN1X1NO35fWk=";
+      hash = "sha256-ey+np/OPOXy2C9aJbNQXdAcpcLHBUfqGMcjzfL0Ni1c=";
     };
 
     deps = callPackage ./deps_0_16.nix { };

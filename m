From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exploitdb: 2026-11-30 -> 2026-12-01
Date: Wed, 02 Dec 2026 08:35:40 +0000
Message-ID: <596489.patch.7a3a462baa3c@nixpkgs.nixlore.dev>
In-Reply-To: <596489@nixpkgs.nixlore.dev>
References: <596489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596489/commits/7a3a462baa3c321f739b764469eef9e50e47667f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/exploit-database/exploitdb/-/compare/2026-11-30...2026-12-01
---
 pkgs/by-name/ex/exploitdb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/exploitdb/package.nix b/pkgs/by-name/ex/exploitdb/package.nix
index 12ca95202979..d7adb5ae6e08 100644
--- a/pkgs/by-name/ex/exploitdb/package.nix
+++ b/pkgs/by-name/ex/exploitdb/package.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "exploitdb";
-  version = "2026-11-30";
+  version = "2026-12-01";
 
   src = fetchFromGitLab {
     owner = "exploit-database";
     repo = "exploitdb";
     tag = finalAttrs.version;
-    hash = "sha256-QRovS48zNGrfxNJmXtwCUMg1ndTMtSHKF/b+lO6lCW8=";
+    hash = "sha256-0vDVrGO7q+9a/YnyohrdTCF/bjGpZYQw2WCrfdF7d4A=";
   };
 
   nativeBuildInputs = [ makeWrapper ];

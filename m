From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.openmm: 8.6.0 -> 8.6.1
Date: Sat, 12 Sep 2026 01:10:10 +0000
Message-ID: <562440.patch.5230a0cd5aaa@nixpkgs.nixlore.dev>
In-Reply-To: <562440@nixpkgs.nixlore.dev>
References: <562440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562440/commits/5230a0cd5aaa2490a28988fcc2abe9f55e2df634
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openmm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openmm/package.nix b/pkgs/by-name/op/openmm/package.nix
index 9d21cb32326c..591afee1b7ac 100644
--- a/pkgs/by-name/op/openmm/package.nix
+++ b/pkgs/by-name/op/openmm/package.nix
@@ -27,7 +27,7 @@ let
 in
 effectiveStdenv.mkDerivation (finalAttrs: {
   pname = "openmm";
-  version = "8.6.0";
+  version = "8.6.1";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -36,7 +36,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     owner = "openmm";
     repo = "openmm";
     tag = finalAttrs.version;
-    hash = "sha256-G4OPiQ5GWM0Uu/fRK8TZoS/12fLkjtRSSXxKYSSJ3M8=";
+    hash = "sha256-CLLsgj9S70rhlGFakSlLSUmCWWDkxGunwiAq+7MwZok=";
   };
 
   # "This test is stochastic and may occasionally fail". It does.

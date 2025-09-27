From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.monolith: 20250314 -> 20250922
Date: Sat, 27 Sep 2025 00:50:26 +0000
Message-ID: <446490.patch.ad5e5a28280d@nixpkgs.nixlore.dev>
In-Reply-To: <446490@nixpkgs.nixlore.dev>
References: <446490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446490/commits/ad5e5a28280d37144509e5c4f228896f0b1475de
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/monolith/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/monolith/default.nix b/pkgs/development/ocaml-modules/monolith/default.nix
index a5945600d140..0abedd3f39d5 100644
--- a/pkgs/development/ocaml-modules/monolith/default.nix
+++ b/pkgs/development/ocaml-modules/monolith/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitLab,
   afl-persistent,
   pprint,
-  version ? "20250314",
+  version ? "20250922",
 }:
 
 buildDunePackage {
@@ -18,7 +18,7 @@ buildDunePackage {
     owner = "fpottier";
     repo = "monolith";
     tag = version;
-    hash = "sha256-hIB3QSOLARumRgpUroTFUzSreHw7kMikGde+mB28sGM=";
+    hash = "sha256-uYUbrWSE99556jiCgDUc8xDaob3rFPXLBMPM3lN6Xh8=";
   };
 
   propagatedBuildInputs = [

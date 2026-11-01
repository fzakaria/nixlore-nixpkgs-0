From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] homebridge: 2.4.0 -> 2.5.0
Date: Sun, 01 Nov 2026 20:17:58 +0000
Message-ID: <581913.patch.f1ffde663951@nixpkgs.nixlore.dev>
In-Reply-To: <581913@nixpkgs.nixlore.dev>
References: <581913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581913/commits/f1ffde663951c987dae3afdf5e50da19372c0c41
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/homebridge/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ho/homebridge/package.nix b/pkgs/by-name/ho/homebridge/package.nix
index fef23f0908b2..07e11e5b47f3 100644
--- a/pkgs/by-name/ho/homebridge/package.nix
+++ b/pkgs/by-name/ho/homebridge/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "homebridge";
-  version = "2.4.0";
+  version = "2.5.0";
 
   src = fetchFromGitHub {
     owner = "homebridge";
     repo = "homebridge";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-S0dm95lqPNgZtueCSZQWxHmYfMIpgbJi+Rs/ClGnrRk=";
+    hash = "sha256-956J5A4Mu8fYIpDDfsp4HHyIWyiW2y0745ftlwqivmI=";
   };
 
-  npmDepsHash = "sha256-uUSUt0TjaO8rh3K/Ob7syBDboISTVRRcvgWKD+VVHkU=";
+  npmDepsHash = "sha256-GB2Bu2fphzdcQzSsrDfREjumpOH2Hgll+/RsTqCaEVs=";
 
   meta = {
     description = "Lightweight emulator of iOS HomeKit API";

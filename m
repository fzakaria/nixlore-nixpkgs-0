From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] homebridge: 2.5.0 -> 2.5.1
Date: Sun, 29 Nov 2026 15:54:12 +0000
Message-ID: <595093.patch.6b074add4e8e@nixpkgs.nixlore.dev>
In-Reply-To: <595093@nixpkgs.nixlore.dev>
References: <595093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595093/commits/6b074add4e8eae8b588369ef1d5740f4a3ad8c48
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/homebridge/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ho/homebridge/package.nix b/pkgs/by-name/ho/homebridge/package.nix
index 07e11e5b47f3..6101b8a1b7a1 100644
--- a/pkgs/by-name/ho/homebridge/package.nix
+++ b/pkgs/by-name/ho/homebridge/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "homebridge";
-  version = "2.5.0";
+  version = "2.5.1";
 
   src = fetchFromGitHub {
     owner = "homebridge";
     repo = "homebridge";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-956J5A4Mu8fYIpDDfsp4HHyIWyiW2y0745ftlwqivmI=";
+    hash = "sha256-wa3Mo/swikn+nmRBpSbSMjQ19qhlEjENhAObBwCYQdU=";
   };
 
-  npmDepsHash = "sha256-GB2Bu2fphzdcQzSsrDfREjumpOH2Hgll+/RsTqCaEVs=";
+  npmDepsHash = "sha256-PXCRF3ZVsyIitPdAAWNiEOD61a+44yeT/S9sHXOXtIk=";
 
   meta = {
     description = "Lightweight emulator of iOS HomeKit API";

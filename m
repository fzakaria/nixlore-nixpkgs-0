From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] models-dev: sdk-v0.0.5-unstable-2026-07-26 -> sdk-v0.0.5-unstable-2026-08-04
Date: Tue, 04 Aug 2026 10:24:09 +0000
Message-ID: <549092.patch.17b333029693@nixpkgs.nixlore.dev>
In-Reply-To: <549092@nixpkgs.nixlore.dev>
References: <549092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549092/commits/17b33302969399d80e52dcf9afabd6ab671aea3d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/models-dev/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/models-dev/package.nix b/pkgs/by-name/mo/models-dev/package.nix
index cb8c7160213b..dcf42137dd1d 100644
--- a/pkgs/by-name/mo/models-dev/package.nix
+++ b/pkgs/by-name/mo/models-dev/package.nix
@@ -8,12 +8,12 @@
 }:
 let
   pname = "models-dev";
-  version = "sdk-v0.0.5-unstable-2026-07-26";
+  version = "sdk-v0.0.5-unstable-2026-08-04";
   src = fetchFromGitHub {
     owner = "anomalyco";
     repo = "models.dev";
-    rev = "c40d2ae92595fd40962923b100b93405e597b6b1";
-    hash = "sha256-ci4Flm9HETLm8Zgmwprtl8fAnUssgbGadjB6fEW6eo4=";
+    rev = "183bea88e4c0e9922c81eddb3987d9edb3a640ed";
+    hash = "sha256-h7GsDMuZFOzFVR0Yp3C0fEJAqQi0XLrC/hohMUKE6/8=";
   };
 
   node_modules = stdenvNoCC.mkDerivation {

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] models-dev: 0-unstable-2026-02-07 -> 0-unstable-2026-02-14
Date: Sat, 14 Feb 2026 12:40:57 +0000
Message-ID: <490378.patch.b9847c2e52a5@nixpkgs.nixlore.dev>
In-Reply-To: <490378@nixpkgs.nixlore.dev>
References: <490378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490378/commits/b9847c2e52a56e1be8536cd51dda9a9bfa0223f1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/models-dev/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/models-dev/package.nix b/pkgs/by-name/mo/models-dev/package.nix
index 5a5e429dd1e4..811f5ab8b997 100644
--- a/pkgs/by-name/mo/models-dev/package.nix
+++ b/pkgs/by-name/mo/models-dev/package.nix
@@ -9,12 +9,12 @@
 }:
 let
   pname = "models-dev";
-  version = "0-unstable-2026-02-07";
+  version = "0-unstable-2026-02-14";
   src = fetchFromGitHub {
     owner = "anomalyco";
     repo = "models.dev";
-    rev = "e1747322adc49416ca2dcd52de1bbcda6fdbaf1f";
-    hash = "sha256-ZVMPh8DYQdFDYdF0Jvfh4gKEGrRsdypws4GjLjsfXFU=";
+    rev = "5a008354709f3331f1070cb2c70c184ac8845996";
+    hash = "sha256-XMblZXkqrtZSHa0d96sbPtcMQCJfnHZdnQEpaZqc0O0=";
   };
 
   node_modules = stdenvNoCC.mkDerivation {

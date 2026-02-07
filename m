From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] models-dev: 0-unstable-2026-01-30 -> 0-unstable-2026-02-07
Date: Sat, 07 Feb 2026 07:59:10 +0000
Message-ID: <487877.patch.0768688b80f4@nixpkgs.nixlore.dev>
In-Reply-To: <487877@nixpkgs.nixlore.dev>
References: <487877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487877/commits/0768688b80f4a6434e76ec8775b25bc835f876f2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/models-dev/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/models-dev/package.nix b/pkgs/by-name/mo/models-dev/package.nix
index c8e822816436..5a5e429dd1e4 100644
--- a/pkgs/by-name/mo/models-dev/package.nix
+++ b/pkgs/by-name/mo/models-dev/package.nix
@@ -9,12 +9,12 @@
 }:
 let
   pname = "models-dev";
-  version = "0-unstable-2026-01-30";
+  version = "0-unstable-2026-02-07";
   src = fetchFromGitHub {
     owner = "anomalyco";
     repo = "models.dev";
-    rev = "8b2b4b40a1f10a27aa15a4de83a7cee6c2aa9b02";
-    hash = "sha256-FtdPmJU3g9KNBDrxbFQR0Tx0cCmlNS48JSD9AUiB+7s=";
+    rev = "e1747322adc49416ca2dcd52de1bbcda6fdbaf1f";
+    hash = "sha256-ZVMPh8DYQdFDYdF0Jvfh4gKEGrRsdypws4GjLjsfXFU=";
   };
 
   node_modules = stdenvNoCC.mkDerivation {

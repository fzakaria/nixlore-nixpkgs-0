From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] talos-pilot: 0.1.9 -> 0.1.11
Date: Sun, 26 Jul 2026 17:24:04 +0000
Message-ID: <546010.patch.3a2eed7f7d44@nixpkgs.nixlore.dev>
In-Reply-To: <546010@nixpkgs.nixlore.dev>
References: <546010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546010/commits/3a2eed7f7d44276c900ed54a6dfbdc517978e9ea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/talos-pilot/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ta/talos-pilot/package.nix b/pkgs/by-name/ta/talos-pilot/package.nix
index 3103674cfde0..78a410622896 100644
--- a/pkgs/by-name/ta/talos-pilot/package.nix
+++ b/pkgs/by-name/ta/talos-pilot/package.nix
@@ -9,17 +9,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "talos-pilot";
-  version = "0.1.9";
+  version = "0.1.11";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Handfish";
     repo = "talos-pilot";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OZF74efMWQkZgSbOnzyygzt4pRADY1liWVpvnzWns8Y=";
+    hash = "sha256-d0LZAJufOv72T4lfukAKFEKiZOJNAibHQYXhuhFKbAU=";
   };
 
-  cargoHash = "sha256-loCYAgZhNtYs8aBbOJMLkS9i0XglOn6BrodLQROPMPQ=";
+  cargoHash = "sha256-Toa5e0euMwUpSMiMH0nJL3KW98voSlUBl3XgvbTvCFo=";
 
   nativeBuildInputs = [
     protobuf

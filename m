From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] forecast: 0-unstable-2026-10-01 -> 0-unstable-2026-12-06
Date: Mon, 07 Dec 2026 12:55:01 +0000
Message-ID: <598754.patch.e8f8a1345f39@nixpkgs.nixlore.dev>
In-Reply-To: <598754@nixpkgs.nixlore.dev>
References: <598754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598754/commits/e8f8a1345f39039f0998860a2c5e0f88da0cb27b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/forecast/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fo/forecast/package.nix b/pkgs/by-name/fo/forecast/package.nix
index 41a6f02abb4b..040eda39a892 100644
--- a/pkgs/by-name/fo/forecast/package.nix
+++ b/pkgs/by-name/fo/forecast/package.nix
@@ -16,17 +16,17 @@
 
 rustPlatform.buildRustPackage {
   pname = "forecast";
-  version = "0-unstable-2026-10-01";
+  version = "0-unstable-2026-12-06";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "cosmic-utils";
     repo = "forecast";
-    rev = "86b44fa1643e72e127933a8a7e9599b84d4c73b5";
-    hash = "sha256-acr3o76CQoJAMXvFGl6y6gcoiJlbOS9f5xS3SxnhueQ=";
+    rev = "d4665408204d7a9a2cc12750f95da9189b88d8a3";
+    hash = "sha256-ki+nwhs4MQ+cMi94VGOBqfdWfPD70ouLSDVIMTH1Eu8=";
   };
 
-  cargoHash = "sha256-S27A8pn+mrbUmuo5Wd1C9R9r6UxGFAAL9od6tpsBWPY=";
+  cargoHash = "sha256-ZfK3CBpPWaldqR/dd2kbZDYAiVvoGjNiDVVDPO8bR/M=";
 
   nativeBuildInputs = [
     libcosmicAppHook

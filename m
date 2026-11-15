From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aztfexport: 0.20.0 -> 0.21.0
Date: Sun, 15 Nov 2026 17:39:03 +0000
Message-ID: <588681.patch.51ded2a5df3a@nixpkgs.nixlore.dev>
In-Reply-To: <588681@nixpkgs.nixlore.dev>
References: <588681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588681/commits/51ded2a5df3aec05d9fd16e552cb2d980aa4969b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/aztfexport/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/az/aztfexport/package.nix b/pkgs/by-name/az/aztfexport/package.nix
index df341c37252e..f48ca1a6a045 100644
--- a/pkgs/by-name/az/aztfexport/package.nix
+++ b/pkgs/by-name/az/aztfexport/package.nix
@@ -7,16 +7,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "aztfexport";
-  version = "0.20.0";
+  version = "0.21.0";
 
   src = fetchFromGitHub {
     owner = "Azure";
     repo = "aztfexport";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wHI/osu2Jq85zCgh1HfOTuO81mYtQJcSbvlDnXd7Duc=";
+    hash = "sha256-2MK+2EFUXYdU2wfCJ4t3qP6G44vqQCL6HmxlD1sFShQ=";
   };
 
-  vendorHash = "sha256-QDpoOlu1qGNK0ennplusXBgeQWZP3EH7aSStllP8uzw=";
+  vendorHash = "sha256-cbhAtX3CNJSRJTqwyI0lgRqrPuBvlqVnuLAcA73ZfXE=";
 
   ldflags = [
     "-s"

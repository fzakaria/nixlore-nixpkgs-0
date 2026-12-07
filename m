From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hayabusa-sec: 4.5.0 -> 4.5.1
Date: Mon, 07 Dec 2026 17:22:55 +0000
Message-ID: <598836.patch.a6df967df696@nixpkgs.nixlore.dev>
In-Reply-To: <598836@nixpkgs.nixlore.dev>
References: <598836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598836/commits/a6df967df696123515b9ad7d44c183cf3d13cc37
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hayabusa-sec/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ha/hayabusa-sec/package.nix b/pkgs/by-name/ha/hayabusa-sec/package.nix
index ae61e907a721..5a41583e79bb 100644
--- a/pkgs/by-name/ha/hayabusa-sec/package.nix
+++ b/pkgs/by-name/ha/hayabusa-sec/package.nix
@@ -12,18 +12,18 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hayabusa-sec";
-  version = "4.5.0";
+  version = "4.5.1";
 
   src = fetchFromGitHub {
     owner = "Yamato-Security";
     repo = "hayabusa";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wX8ZbaMDwcAQVORc/8r0JSDdZSqUFC85NCyGj1tpoLc=";
+    hash = "sha256-6TKIBdAmWL1hYMDKn7Xfg5kG2VOz9c2X5VtAPUkGonE=";
     # Include the hayabusa-rules
     fetchSubmodules = true;
   };
 
-  cargoHash = "sha256-pxR6rQI7DqaKa1XQj1xzb0DaiKLQxMa2Ig97q3DcpMs=";
+  cargoHash = "sha256-dC7YE/7brf4BsQZtBT7jtfzySOnbkej/W53/QLzwMXA=";
 
   nativeBuildInputs = [
     makeWrapper

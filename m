From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] circumflex: 5.0 -> 5.1
Date: Sun, 08 Nov 2026 16:25:51 +0000
Message-ID: <584993.patch.c0aa60a308d0@nixpkgs.nixlore.dev>
In-Reply-To: <584993@nixpkgs.nixlore.dev>
References: <584993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584993/commits/c0aa60a308d0b8612e3e301e8889a6990bc48acd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/circumflex/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ci/circumflex/package.nix b/pkgs/by-name/ci/circumflex/package.nix
index 5ae0c26e5854..60357aa4c33b 100644
--- a/pkgs/by-name/ci/circumflex/package.nix
+++ b/pkgs/by-name/ci/circumflex/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "circumflex";
-  version = "5.0";
+  version = "5.1";
 
   src = fetchFromGitHub {
     owner = "bensadeh";
     repo = "circumflex";
     tag = finalAttrs.version;
-    hash = "sha256-JjwtLMMKQ5L99IEqFqq80QsBPt/lfJiE0ck4M+nmgbo=";
+    hash = "sha256-MOqm0z3ase/T9NzZ7whVOBAeUnlnDdEIqqXfE/EtgVw=";
   };
 
-  vendorHash = "sha256-0YsQ//6bPP9I0OAHmTHQSSpCqqvE2A+2hPoUz5SEuQI=";
+  vendorHash = "sha256-88JA+WWAl6XXjP222rDvEGWGB2VSMs90+28EsCW9WPE=";
 
   nativeBuildInputs = [
     installShellFiles

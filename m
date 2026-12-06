From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] styx-cli: 4.0.0 -> 5.0.0-rc.0
Date: Sun, 06 Dec 2026 09:59:40 +0000
Message-ID: <598266.patch.d93389328ddc@nixpkgs.nixlore.dev>
In-Reply-To: <598266@nixpkgs.nixlore.dev>
References: <598266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598266/commits/d93389328ddc08f2428c979e1f2b6632f840ec84
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/styx-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/styx-cli/package.nix b/pkgs/by-name/st/styx-cli/package.nix
index 5cccb344c4d1..58d85b6bedf0 100644
--- a/pkgs/by-name/st/styx-cli/package.nix
+++ b/pkgs/by-name/st/styx-cli/package.nix
@@ -8,20 +8,20 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "styx-cli";
-  version = "4.0.0";
+  version = "5.0.0-rc.0";
 
   src = fetchFromGitHub {
     owner = "bearcove";
     repo = "styx";
     tag = "styx-cli-v${finalAttrs.version}";
-    hash = "sha256-uvOUKbJUTDy9ejJI47Zl3JYi8YNISWWeC/IBjxRK47U=";
+    hash = "sha256-ogxqiKXdVuWZuMrVObGOLfV0t7snhRXtQhiGggvyvWY=";
   };
 
   postPatch = ''
     patchShebangs ./scripts
   '';
 
-  cargoHash = "sha256-9HJ6snG4+naBa2c0j+hAXUNnaEfzTaLZ7eU/XYCiCSQ=";
+  cargoHash = "sha256-G9uymThlNbKI+QZa0/sXMUK0a7dK3I2iEYbojiZYdp4=";
 
   cargoBuildFlags = [
     "--package"

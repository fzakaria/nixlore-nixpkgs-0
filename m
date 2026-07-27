From: "vimlinuz" <vimlinuz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lm_sensors: fix homepage URL
Date: Mon, 27 Jul 2026 17:35:22 +0000
Message-ID: <546370.patch.5d16de6ff9bf@nixpkgs.nixlore.dev>
In-Reply-To: <546370@nixpkgs.nixlore.dev>
References: <546370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546370/commits/5d16de6ff9bf8ea71d9e7ef3cd532f1f83facf50
X-GitHub-Login: vimlinuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lm/lm_sensors/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/lm/lm_sensors/package.nix b/pkgs/by-name/lm/lm_sensors/package.nix
index 17af2f0afb8d..8a9f26b830e6 100644
--- a/pkgs/by-name/lm/lm_sensors/package.nix
+++ b/pkgs/by-name/lm/lm_sensors/package.nix
@@ -80,7 +80,7 @@ stdenv.mkDerivation {
   '';
 
   meta = {
-    homepage = "https://hwmon.wiki.kernel.org/lm_sensors";
+    homepage = "https://hwmon.wiki.kernel.org/lm_sensors.html";
     changelog = "https://raw.githubusercontent.com/hramrach/lm-sensors/${tag}/CHANGES";
     description = "Tools for reading hardware sensors - maintained fork";
     license = with lib.licenses; [

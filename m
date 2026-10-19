From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-modbus-exporter: 0.4.1 -> 0.5.0
Date: Mon, 19 Oct 2026 00:46:12 +0000
Message-ID: <575806.patch.e5276730ff7f@nixpkgs.nixlore.dev>
In-Reply-To: <575806@nixpkgs.nixlore.dev>
References: <575806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575806/commits/e5276730ff7f96800995524001a9a9d6570db506
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-modbus-exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-modbus-exporter/package.nix b/pkgs/by-name/pr/prometheus-modbus-exporter/package.nix
index d9f2b017b10d..9d958ae35c37 100644
--- a/pkgs/by-name/pr/prometheus-modbus-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-modbus-exporter/package.nix
@@ -7,13 +7,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "prometheus-modbus-exporter";
-  version = "0.4.1";
+  version = "0.5.0";
 
   src = fetchFromGitHub {
     owner = "richih";
     repo = "modbus_exporter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZkES+CDthYZrNZ7wVO0oRx6pBMX23AyUOhU+OBTD42g=";
+    hash = "sha256-QUFYdu8f8OfYCYy4qQ+WIwHpZDIbtOv3CFLGFRraeU0=";
   };
 
   ldflags = [
@@ -26,7 +26,7 @@ buildGoModule (finalAttrs: {
     "-X github.com/prometheus/common/version.Version=${finalAttrs.version}"
   ];
 
-  vendorHash = "sha256-RfpJLoYPR5Ura3GvLIAePg+fuiaiXig6XaSNCPhZ/Vg=";
+  vendorHash = "sha256-qIxlqWxUIG6QFAUGWcUQntWPeX7AGaJ7KszcSa/j8MA=";
 
   passthru.updateScript = nix-update-script { };
 

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tirith: 0.4.2 -> 0.5.0
Date: Tue, 03 Nov 2026 04:36:15 +0000
Message-ID: <582543.patch.ef9e31d5085f@nixpkgs.nixlore.dev>
In-Reply-To: <582543@nixpkgs.nixlore.dev>
References: <582543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582543/commits/ef9e31d5085ff508272c890b53c82eba750b203c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tirith/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ti/tirith/package.nix b/pkgs/by-name/ti/tirith/package.nix
index 8286fc51594a..98d505b53194 100644
--- a/pkgs/by-name/ti/tirith/package.nix
+++ b/pkgs/by-name/ti/tirith/package.nix
@@ -8,15 +8,15 @@
 }:
 rustPlatform.buildRustPackage (final: {
   pname = "tirith";
-  version = "0.4.2";
+  version = "0.5.0";
   src = fetchFromGitHub {
     owner = "sheeki03";
     repo = "tirith";
     tag = "v${final.version}";
-    hash = "sha256-5feylgprI/k+Y3dNeEdl3/TpNBdvjRA6u8RjD4eMQP4=";
+    hash = "sha256-3gnBEVkYyASzkR7hcZbPKV1QYB30AhS2TQsSY4LPgNU=";
   };
 
-  cargoHash = "sha256-J58LW86QbSU4us6MCq8I0Oh8+uSHsSigEQwsXVNu4LU=";
+  cargoHash = "sha256-gM5ahD7EXWiYBskYlO9h54387S8pmean9WeVfFCN7KY=";
 
   cargoBuildFlags = [
     "-p"

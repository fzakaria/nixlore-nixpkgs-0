From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] museum: 1.3.68 -> 1.3.70
Date: Sun, 15 Nov 2026 23:23:31 +0000
Message-ID: <588795.patch.ef2deda5c426@nixpkgs.nixlore.dev>
In-Reply-To: <588795@nixpkgs.nixlore.dev>
References: <588795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588795/commits/ef2deda5c426afd8aa6a77749a215d6c298224b6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/museum/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mu/museum/package.nix b/pkgs/by-name/mu/museum/package.nix
index 0d2023cedae0..90043b48860d 100644
--- a/pkgs/by-name/mu/museum/package.nix
+++ b/pkgs/by-name/mu/museum/package.nix
@@ -10,17 +10,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "museum";
-  version = "1.3.68";
+  version = "1.3.70";
 
   src = fetchFromGitHub {
     owner = "ente";
     repo = "ente";
     sparseCheckout = [ "server" ];
     tag = "photos-v${finalAttrs.version}";
-    hash = "sha256-hQXigKk0dgGblwxU//1qN9KWmbhOIh52AtQGArt5rDk=";
+    hash = "sha256-fkGhC5htmeUIPADQWT1XFxBu3gciz1yVRQ4cEnu6kOw=";
   };
 
-  vendorHash = "sha256-F57cQaTD84N3Zk2Cbdp603VD7YkAmPgf0WgWM6cykFA=";
+  vendorHash = "sha256-H72pqaLsW2AgljnqGV3VBazDhLcheFqn84ilduaejh0=";
 
   sourceRoot = "${finalAttrs.src.name}/server";
 

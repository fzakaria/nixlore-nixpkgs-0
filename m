From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] soteria: 0.2.0 -> 0.3.0
Date: Tue, 11 Nov 2025 02:23:47 +0000
Message-ID: <460547.patch.9de8b678c558@nixpkgs.nixlore.dev>
In-Reply-To: <460547@nixpkgs.nixlore.dev>
References: <460547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460547/commits/9de8b678c55889b738d9d85461aa782708033064
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/soteria/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/so/soteria/package.nix b/pkgs/by-name/so/soteria/package.nix
index 97fd607200b5..5bbcf36fa4c2 100644
--- a/pkgs/by-name/so/soteria/package.nix
+++ b/pkgs/by-name/so/soteria/package.nix
@@ -12,7 +12,7 @@
   polkit,
 }:
 let
-  version = "0.2.0";
+  version = "0.3.0";
 in
 rustPlatform.buildRustPackage {
   pname = "soteria";
@@ -22,10 +22,10 @@ rustPlatform.buildRustPackage {
     owner = "imvaskel";
     repo = "soteria";
     tag = "v${version}";
-    hash = "sha256-bZhxz6aycx7J3itInSsl2glbIs6OpIEkfSp3nYfPojk=";
+    hash = "sha256-Wz6RrP0VJmjBsKSbAKPsswHGmtKLbtAb4aRoBrcAtSE=";
   };
 
-  cargoHash = "sha256-rxZRDx+5srBbMTVLMNH8liOqjyg90FvTaTT7g+3fq7E=";
+  cargoHash = "sha256-NassRx22MLIMFqjXYukQD4ctTgsEFWEEWu3ASu11xmA=";
 
   nativeBuildInputs = [
     pkg-config

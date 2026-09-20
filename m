From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grav_2: 2.1.3 -> 2.1.8
Date: Sun, 20 Sep 2026 10:47:19 +0000
Message-ID: <565202.patch.4fba7e05b2cf@nixpkgs.nixlore.dev>
In-Reply-To: <565202@nixpkgs.nixlore.dev>
References: <565202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565202/commits/4fba7e05b2cf265895d9685f540ef60a72c369b6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grav_2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/grav_2/package.nix b/pkgs/by-name/gr/grav_2/package.nix
index be8af70dba9a..9d09539b90aa 100644
--- a/pkgs/by-name/gr/grav_2/package.nix
+++ b/pkgs/by-name/gr/grav_2/package.nix
@@ -7,7 +7,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "grav";
-  version = "2.1.3";
+  version = "2.1.8";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -18,7 +18,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     in
     fetchzip {
       url = "https://github.com/getgrav/grav/releases/download/${v}/grav-admin-v${v}.zip";
-      hash = "sha256-2mykoPPZADKBqUfrc3CYf0cNXOFsocPer152VsnPwNo=";
+      hash = "sha256-PoHk9wxb66TJGIQ98QW48lpG1tOkzTJy/rXNr6qLirc=";
     };
 
   patches = [

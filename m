From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gopass: 1.17.4 -> 1.17.5
Date: Mon, 30 Nov 2026 20:17:06 +0000
Message-ID: <595774.patch.efdb6fe8374f@nixpkgs.nixlore.dev>
In-Reply-To: <595774@nixpkgs.nixlore.dev>
References: <595774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595774/commits/efdb6fe8374fbdac3ae3696eae7aaaf31d8379e4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gopass/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gopass/package.nix b/pkgs/by-name/go/gopass/package.nix
index 8e6ae30827a7..463c3738095c 100644
--- a/pkgs/by-name/go/gopass/package.nix
+++ b/pkgs/by-name/go/gopass/package.nix
@@ -28,7 +28,7 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "gopass";
-  version = "1.17.4";
+  version = "1.17.5";
 
   nativeBuildInputs = [
     installShellFiles
@@ -39,10 +39,10 @@ buildGoModule (finalAttrs: {
     owner = "gopasspw";
     repo = "gopass";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HjCDjj2av2Uw8zQVEWxu/Wa8/s9Jy9yfl3lVneQs88o=";
+    hash = "sha256-Ocm2GctmIEyrz2lzW+Hza8WJz08LZPx7CJaZmAXqeLg=";
   };
 
-  vendorHash = "sha256-Rn04iPVok88sr+tQZT6B0oWftpi7J7aWHaC+wGp2JK4=";
+  vendorHash = "sha256-QjujMbJZ/48JZPwHIvbnmP7un0mY2jmiDD+CJGTRc4Q=";
 
   subPackages = [ "." ];
 

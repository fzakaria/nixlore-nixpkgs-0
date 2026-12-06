From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] nelm: 2.2.0 -> 2.4.0
Date: Sun, 06 Dec 2026 17:28:56 +0000
Message-ID: <598381.patch.60ea400ab229@nixpkgs.nixlore.dev>
In-Reply-To: <598381@nixpkgs.nixlore.dev>
References: <598381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598381/commits/60ea400ab22980d11e8676285315b4e38bbabebb
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nelm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/nelm/package.nix b/pkgs/by-name/ne/nelm/package.nix
index 22d7e8acc768..c8e27f388777 100644
--- a/pkgs/by-name/ne/nelm/package.nix
+++ b/pkgs/by-name/ne/nelm/package.nix
@@ -10,7 +10,7 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "nelm";
-  version = "2.2.0";
+  version = "2.4.0";
   strictDeps = true;
   __structuredAttrs = true;
 
@@ -18,10 +18,10 @@ buildGoModule (finalAttrs: {
     owner = "werf";
     repo = "nelm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GwD/tz7tI0iAwwWRYtFtjASff9agrXPVTlDJ/7cCpfk=";
+    hash = "sha256-9DaIhWiDoVhi2w8ZPR+ANyi7tSLF5pWfrxVfPH+Sfoo=";
   };
 
-  vendorHash = "sha256-QluzTRw+/fcFPpzsqfkQjheWQk0a+cc/LXIZizTqux8=";
+  vendorHash = "sha256-xB98/dV2ijj15ZOxTf65tR036ilRIAaLju9SFbX4bLc=";
 
   subPackages = [ "cmd/nelm" ];
 

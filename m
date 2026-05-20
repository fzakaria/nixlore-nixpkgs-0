From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vgmstream: 2083 -> 2117
Date: Wed, 20 May 2026 09:40:26 +0000
Message-ID: <522193.patch.13741d97ad1d@nixpkgs.nixlore.dev>
In-Reply-To: <522193@nixpkgs.nixlore.dev>
References: <522193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522193/commits/13741d97ad1d9eff94a97ecdafabcc72f7e5a62b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vg/vgmstream/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vg/vgmstream/package.nix b/pkgs/by-name/vg/vgmstream/package.nix
index e9812a8fec9c..566a5303cd00 100644
--- a/pkgs/by-name/vg/vgmstream/package.nix
+++ b/pkgs/by-name/vg/vgmstream/package.nix
@@ -23,13 +23,13 @@ assert lib.assertMsg (
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vgmstream";
-  version = "2083";
+  version = "2117";
 
   src = fetchFromGitHub {
     owner = "vgmstream";
     repo = "vgmstream";
     tag = "r${finalAttrs.version}";
-    hash = "sha256-iSl4rkyJhZIyxVnX55zFu98PTv3ekEJrOaPIb+KOcRE=";
+    hash = "sha256-8huZ4ClAkAZDT0veLbbqz6G8C3OFjhGOy9+DvF9a+FM=";
   };
 
   outputs = [ "out" ] ++ lib.optional audaciousSupport "audacious";

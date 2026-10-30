From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vgmstream: 2117 -> 2168
Date: Fri, 30 Oct 2026 22:41:39 +0000
Message-ID: <581165.patch.cb660c924dfe@nixpkgs.nixlore.dev>
In-Reply-To: <581165@nixpkgs.nixlore.dev>
References: <581165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581165/commits/cb660c924dfed6deea606766badcad0c818daaf4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vg/vgmstream/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vg/vgmstream/package.nix b/pkgs/by-name/vg/vgmstream/package.nix
index 566a5303cd00..bb3132e94e24 100644
--- a/pkgs/by-name/vg/vgmstream/package.nix
+++ b/pkgs/by-name/vg/vgmstream/package.nix
@@ -23,13 +23,13 @@ assert lib.assertMsg (
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vgmstream";
-  version = "2117";
+  version = "2168";
 
   src = fetchFromGitHub {
     owner = "vgmstream";
     repo = "vgmstream";
     tag = "r${finalAttrs.version}";
-    hash = "sha256-8huZ4ClAkAZDT0veLbbqz6G8C3OFjhGOy9+DvF9a+FM=";
+    hash = "sha256-QDu1I0AAgmPRdavu/scgJkPD59iGHKM3/10GwqEne3g=";
   };
 
   outputs = [ "out" ] ++ lib.optional audaciousSupport "audacious";

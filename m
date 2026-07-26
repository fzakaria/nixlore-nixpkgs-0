From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bbrew: 2.3.1 -> 2.3.2
Date: Sun, 26 Jul 2026 11:07:42 +0000
Message-ID: <545912.patch.271b95e43c33@nixpkgs.nixlore.dev>
In-Reply-To: <545912@nixpkgs.nixlore.dev>
References: <545912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545912/commits/271b95e43c33a4ce631d606db117985ca4d5bb11
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bb/bbrew/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bb/bbrew/package.nix b/pkgs/by-name/bb/bbrew/package.nix
index 6c0ed0daf9d2..d65b9dc3740b 100644
--- a/pkgs/by-name/bb/bbrew/package.nix
+++ b/pkgs/by-name/bb/bbrew/package.nix
@@ -8,14 +8,14 @@
 
 buildGoModule (finalAttrs: {
   pname = "bbrew";
-  version = "2.3.1";
+  version = "2.3.2";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Valkyrie00";
     repo = "bold-brew";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-g74rBvBlw/rlLmZdJtIeIp0sba0Q6kFyhlHTwegOA+0=";
+    hash = "sha256-auHOKirhRtrYCaKqWeOgRVI+zzVIEGhkkuO290Zh3SA=";
   };
 
   vendorHash = "sha256-5gFyfyerRKfq0uGkyIJ1W4XLhyRR5qPyhc/f2Y2skrI=";

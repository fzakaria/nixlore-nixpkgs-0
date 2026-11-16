From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sysstat: 12.8.0 -> 12.8.1
Date: Mon, 16 Nov 2026 03:08:42 +0000
Message-ID: <588865.patch.ef6c41fb2d8c@nixpkgs.nixlore.dev>
In-Reply-To: <588865@nixpkgs.nixlore.dev>
References: <588865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588865/commits/ef6c41fb2d8ce9b7bf84892ef7a3f0e082620e64
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/sysstat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sy/sysstat/package.nix b/pkgs/by-name/sy/sysstat/package.nix
index 55c2ce695183..dbee32b78ef2 100644
--- a/pkgs/by-name/sy/sysstat/package.nix
+++ b/pkgs/by-name/sy/sysstat/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sysstat";
-  version = "12.8.0";
+  version = "12.8.1";
 
   src = fetchFromGitHub {
     owner = "sysstat";
     repo = "sysstat";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iBGxggoA6x0VYWgF0QiPnmyjyTSetA1BZwFRBU55s4I=";
+    hash = "sha256-5OTsYpN3uKqdr45cDkabPzt/3RnGCMElKodff3sgFEQ=";
   };
 
   buildInputs = [ gettext ];

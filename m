From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] magic-vlsi: 8.3.709 -> 8.3.711
Date: Tue, 08 Dec 2026 09:54:19 +0000
Message-ID: <599151.patch.d2e590339480@nixpkgs.nixlore.dev>
In-Reply-To: <599151@nixpkgs.nixlore.dev>
References: <599151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599151/commits/d2e5903394806c51ce7092667823c24f2e65cd3d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/magic-vlsi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/magic-vlsi/package.nix b/pkgs/by-name/ma/magic-vlsi/package.nix
index 5aa42fad6b55..dd33f83adf83 100644
--- a/pkgs/by-name/ma/magic-vlsi/package.nix
+++ b/pkgs/by-name/ma/magic-vlsi/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "magic-vlsi";
-  version = "8.3.709";
+  version = "8.3.711";
 
   src = fetchFromGitHub {
     owner = "RTimothyEdwards";
     repo = "magic";
     tag = finalAttrs.version;
-    hash = "sha256-ABCuH6ijZYOaa8VE+2sNSJ7hW/mzB5HoMifg2Zt9P/Q=";
+    hash = "sha256-h/esrGOdDu+7U+/QU0AM3GrBXr7rSVCu2W8a1zr5RkA=";
   };
 
   hardeningDisable = [ "fortify" ];

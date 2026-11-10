From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stellarsolver: 2.8 -> 2.9
Date: Tue, 10 Nov 2026 09:20:08 +0000
Message-ID: <586011.patch.bb2838748d93@nixpkgs.nixlore.dev>
In-Reply-To: <586011@nixpkgs.nixlore.dev>
References: <586011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586011/commits/bb2838748d9399a6132ab5be8b77afc00eb113ad
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stellarsolver/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/stellarsolver/package.nix b/pkgs/by-name/st/stellarsolver/package.nix
index 79f447a39489..7b1ad0cabd44 100644
--- a/pkgs/by-name/st/stellarsolver/package.nix
+++ b/pkgs/by-name/st/stellarsolver/package.nix
@@ -11,13 +11,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "stellarsolver";
-  version = "2.8";
+  version = "2.9";
 
   src = fetchFromGitHub {
     owner = "rlancaste";
     repo = "stellarsolver";
     rev = finalAttrs.version;
-    sha256 = "sha256-bc/IkPg5IhkZ0Y5fOlyDi/m+ibHciaaaeC8KWrhkdi0=";
+    sha256 = "sha256-ez0YAVEKG42bjRkxhTkYNJTGpPbSvLDf+RzmTJURJyo=";
   };
 
   nativeBuildInputs = [ cmake ];

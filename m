From: "Philippe Loctaux" <p@philippeloctaux.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mactrix: 0.3.0 -> 0.5.0
Date: Thu, 29 Oct 2026 09:44:52 +0000
Message-ID: <580438.patch.8c983564c46b@nixpkgs.nixlore.dev>
In-Reply-To: <580438@nixpkgs.nixlore.dev>
References: <580438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580438/commits/8c983564c46b5ac9c54486ecb2fa087af0294004
X-GitHub-Login: deadbaed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mactrix/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mactrix/package.nix b/pkgs/by-name/ma/mactrix/package.nix
index 40b058c815cf..437d157eb628 100644
--- a/pkgs/by-name/ma/mactrix/package.nix
+++ b/pkgs/by-name/ma/mactrix/package.nix
@@ -9,11 +9,11 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "mactrix";
-  version = "0.3.0";
+  version = "0.5.0";
 
   src = fetchurl {
     url = "https://github.com/viktorstrate/mactrix/releases/download/v${version}/Mactrix.app.zip";
-    hash = "sha256-Y4ydihGSGKNXDatzW/cpJYS1lwjnkIdhVtdr+Y5eaa0=";
+    hash = "sha256-siBdw6g0llaoE2g+N7193idyaIR/Iw5vjYrjW9cxbdc=";
   };
 
   strictDeps = true;

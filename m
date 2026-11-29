From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flix: 0.80.0 -> 0.81.0
Date: Sun, 29 Nov 2026 21:15:32 +0000
Message-ID: <595227.patch.9d1c03d0c50f@nixpkgs.nixlore.dev>
In-Reply-To: <595227@nixpkgs.nixlore.dev>
References: <595227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595227/commits/9d1c03d0c50fc59312fb347e2b3a0203fd6dd352
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flix/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/flix/package.nix b/pkgs/by-name/fl/flix/package.nix
index f38ab9deba0f..311685214c45 100644
--- a/pkgs/by-name/fl/flix/package.nix
+++ b/pkgs/by-name/fl/flix/package.nix
@@ -8,11 +8,11 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "flix";
-  version = "0.80.0";
+  version = "0.81.0";
 
   src = fetchurl {
     url = "https://github.com/flix/flix/releases/download/v${version}/flix.jar";
-    sha256 = "sha256-Dp3sHpMHGtpeq6Lhh0mfCIC1dOfk72KTfW8xxmHB/aA=";
+    sha256 = "sha256-itwg1g4qYieqFneCRIAy6xeoe1WRr3pAwY8yiXMsm3Q=";
   };
 
   dontUnpack = true;

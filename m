From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nanosvg: 0-unstable-2025-09-20 -> 0-unstable-2025-09-28
Date: Sun, 05 Oct 2025 02:40:57 +0000
Message-ID: <448718.patch.f2b770a24856@nixpkgs.nixlore.dev>
In-Reply-To: <448718@nixpkgs.nixlore.dev>
References: <448718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448718/commits/f2b770a24856f7d56c43118098f2adf5173e3b7c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nanosvg/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/na/nanosvg/package.nix b/pkgs/by-name/na/nanosvg/package.nix
index 01588e4d0f25..e40d6d49ec5b 100644
--- a/pkgs/by-name/na/nanosvg/package.nix
+++ b/pkgs/by-name/na/nanosvg/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation {
   pname = "nanosvg";
-  version = "0-unstable-2025-09-20";
+  version = "0-unstable-2025-09-28";
 
   src = fetchFromGitHub {
     owner = "memononen";
     repo = "nanosvg";
-    rev = "d55a1fe69b1c7f41cf555a7135d54761efb1e56b";
-    hash = "sha256-OSOnBtXibFztJ8GLh+XFI6b7egcgkGFXfqI2V5tnDD0=";
+    rev = "66579081d84b613daa49a64f76357ce65925e13b";
+    hash = "sha256-wdT0FIGSlfjDK1k95t17NIF2mEWLkJVAZL9TImehIUE=";
   };
 
   nativeBuildInputs = [ cmake ];

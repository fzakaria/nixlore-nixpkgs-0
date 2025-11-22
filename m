From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nanosvg: 0-unstable-2025-09-28 -> 0-unstable-2025-11-21
Date: Sat, 22 Nov 2025 22:09:04 +0000
Message-ID: <464118.patch.d79ad52aa6a9@nixpkgs.nixlore.dev>
In-Reply-To: <464118@nixpkgs.nixlore.dev>
References: <464118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464118/commits/d79ad52aa6a92ac94e20ed7d5b63a785b3d6400d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nanosvg/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/na/nanosvg/package.nix b/pkgs/by-name/na/nanosvg/package.nix
index e40d6d49ec5b..43229b7e6e88 100644
--- a/pkgs/by-name/na/nanosvg/package.nix
+++ b/pkgs/by-name/na/nanosvg/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation {
   pname = "nanosvg";
-  version = "0-unstable-2025-09-28";
+  version = "0-unstable-2025-11-21";
 
   src = fetchFromGitHub {
     owner = "memononen";
     repo = "nanosvg";
-    rev = "66579081d84b613daa49a64f76357ce65925e13b";
-    hash = "sha256-wdT0FIGSlfjDK1k95t17NIF2mEWLkJVAZL9TImehIUE=";
+    rev = "5cefd9847949af6df13f65027fd43af5a7513633";
+    hash = "sha256-BozXqp3pNxAew+aFUbh6M3ppVQ+U7XMmMCbGT1urfWE=";
   };
 
   nativeBuildInputs = [ cmake ];

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stb: 0-unstable-2026-04-15 -> 0-unstable-2026-11-19
Date: Wed, 26 Aug 2026 00:36:14 +0000
Message-ID: <556581.patch.2b40a3e51a08@nixpkgs.nixlore.dev>
In-Reply-To: <556581@nixpkgs.nixlore.dev>
References: <556581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556581/commits/2b40a3e51a085cd1a100bc1ce9268181b3b3f2fc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stb/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stb/package.nix b/pkgs/by-name/st/stb/package.nix
index cd3e8b268a66..02476a7238d4 100644
--- a/pkgs/by-name/st/stb/package.nix
+++ b/pkgs/by-name/st/stb/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "stb";
-  version = "0-unstable-2026-04-15";
+  version = "0-unstable-2026-11-19";
 
   src = fetchFromGitHub {
     owner = "nothings";
     repo = "stb";
-    rev = "31c1ad37456438565541f4919958214b6e762fb4";
-    hash = "sha256-m2yNUlA37hDkKQVrQ+R8nufHfW/cXLnMo+n1X1Cyun0=";
+    rev = "6b5799bae8a1fe3792691ef4b72ae26434c3e799";
+    hash = "sha256-mfsRj/uWJ6NQpwbndGjHwDwqNomAWgaC+/kVR9nPL98=";
   };
 
   nativeBuildInputs = [ copyPkgconfigItems ];

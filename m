From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] diction: 1.13 -> 1.14
Date: Mon, 24 Nov 2025 19:35:31 +0000
Message-ID: <464671.patch.b84b55d097f4@nixpkgs.nixlore.dev>
In-Reply-To: <464671@nixpkgs.nixlore.dev>
References: <464671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464671/commits/b84b55d097f418e170881fb3ebd89d5c7b6e0818
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/diction/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/di/diction/package.nix b/pkgs/by-name/di/diction/package.nix
index e398024ea7b1..f0c6dd42461e 100644
--- a/pkgs/by-name/di/diction/package.nix
+++ b/pkgs/by-name/di/diction/package.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation rec {
   pname = "diction";
-  version = "1.13";
+  version = "1.14";
 
   src = fetchurl {
-    url = "http://www.moria.de/~michael/diction/${pname}-${version}.tar.gz";
-    sha256 = "08fi971b8qa4xycxbgb42i6b5ms3qx9zpp5hwpbxy2vypfs0wph9";
+    url = "https://www.moria.de/~michael/comp/diction/diction-${version}.tar.gz";
+    hash = "sha256-2gEvs6XLplZtI4zahpsM7NvvBFJ4DE02gQCoQEcv1/w=";
   };
 
   meta = {

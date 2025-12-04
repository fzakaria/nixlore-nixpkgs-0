From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rosegarden: 25.06 -> 26.06
Date: Thu, 04 Dec 2025 00:42:38 +0000
Message-ID: <467666.patch.e4b8108f8545@nixpkgs.nixlore.dev>
In-Reply-To: <467666@nixpkgs.nixlore.dev>
References: <467666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467666/commits/e4b8108f85456b635892502852b546d2e300458f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rosegarden/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ro/rosegarden/package.nix b/pkgs/by-name/ro/rosegarden/package.nix
index 5e215f689027..573ab63a9d18 100644
--- a/pkgs/by-name/ro/rosegarden/package.nix
+++ b/pkgs/by-name/ro/rosegarden/package.nix
@@ -31,11 +31,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rosegarden";
-  version = "25.06";
+  version = "26.06";
 
   src = fetchurl {
     url = "mirror://sourceforge/rosegarden/rosegarden-${finalAttrs.version}.tar.xz";
-    sha256 = "sha256-df5SsAWJlHHMSw5JVL5dNe4c6PQWWauO9IomF4qlw20=";
+    sha256 = "sha256-ddnwHGqkbRoIwawp7jdeSqsdzbZw+3IwqeacCUWNO9k=";
   };
 
   postPhase = ''

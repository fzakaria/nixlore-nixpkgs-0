From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/20] cxxtools: fix homepage
Date: Sat, 26 Sep 2026 10:23:17 +0000
Message-ID: <567135.patch.1f858f9e408d@nixpkgs.nixlore.dev>
In-Reply-To: <567135@nixpkgs.nixlore.dev>
References: <567135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567135/commits/1f858f9e408deb7d9dae54b58161ab220f0b60d1
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cx/cxxtools/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cx/cxxtools/package.nix b/pkgs/by-name/cx/cxxtools/package.nix
index bad3b441dcaf..262941f94da3 100644
--- a/pkgs/by-name/cx/cxxtools/package.nix
+++ b/pkgs/by-name/cx/cxxtools/package.nix
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   meta = {
-    homepage = "http://www.tntnet.org/cxxtools.html";
+    homepage = "https://github.com/maekitalo/cxxtools";
     description = "Comprehensive C++ class library for Unix and Linux";
     platforms = lib.platforms.linux;
     license = lib.licenses.lgpl21;

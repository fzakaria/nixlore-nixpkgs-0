From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qsynth: 1.0.4 -> 1.0.5
Date: Sun, 08 Mar 2026 21:20:54 +0000
Message-ID: <498029.patch.bb94b9c8ccc6@nixpkgs.nixlore.dev>
In-Reply-To: <498029@nixpkgs.nixlore.dev>
References: <498029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498029/commits/bb94b9c8ccc6dc16577a0390fe341f899bd66c43
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qs/qsynth/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qs/qsynth/package.nix b/pkgs/by-name/qs/qsynth/package.nix
index e5a8641791ce..9df03820e21d 100644
--- a/pkgs/by-name/qs/qsynth/package.nix
+++ b/pkgs/by-name/qs/qsynth/package.nix
@@ -12,11 +12,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qsynth";
-  version = "1.0.4";
+  version = "1.0.5";
 
   src = fetchurl {
     url = "mirror://sourceforge/qsynth/qsynth-${finalAttrs.version}.tar.gz";
-    hash = "sha256-nP08/Vzlf0WVSaPhCRgGqy/rsFRKH0OJfinvnx7tbww=";
+    hash = "sha256-s1z3gjKZKmsPYFrB6TFHijMUeL9xovSudQ1xphJK3Ng=";
   };
 
   nativeBuildInputs = [

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cimg: 3.7.6 -> 4.0.8
Date: Sat, 04 Jul 2026 01:27:18 +0000
Message-ID: <538292.patch.9dfb98c42e16@nixpkgs.nixlore.dev>
In-Reply-To: <538292@nixpkgs.nixlore.dev>
References: <538292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538292/commits/9dfb98c42e16f462b4dd0ca12a5beab417ba679b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/cimg/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ci/cimg/package.nix b/pkgs/by-name/ci/cimg/package.nix
index 5b80cab7dbc5..74449e06d34e 100644
--- a/pkgs/by-name/ci/cimg/package.nix
+++ b/pkgs/by-name/ci/cimg/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cimg";
-  version = "3.7.6";
+  version = "4.0.8";
 
   src = fetchFromGitHub {
     owner = "GreycLab";
     repo = "CImg";
     tag = "v.${finalAttrs.version}";
-    hash = "sha256-7VZU1/iZH0mtnWaPLRXXYRmpv1tbHKlTglQXIFaocWs=";
+    hash = "sha256-FzogMwBI/CEgC/94ca3pkvWoJmP4u/Sslytw9xykmD8=";
   };
 
   outputs = [

From: "Philipp Middendorf" <philipp.middendorf@desy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcppt: 4.2.1 -> 5.0.0
Date: Fri, 19 Dec 2025 13:19:46 +0000
Message-ID: <472381.patch.3799a6831300@nixpkgs.nixlore.dev>
In-Reply-To: <472381@nixpkgs.nixlore.dev>
References: <472381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472381/commits/3799a6831300fca80fd5e0609bab7bdacd655f54
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcppt/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fc/fcppt/package.nix b/pkgs/by-name/fc/fcppt/package.nix
index bc83eafb1f7a..75b8bebddc3d 100644
--- a/pkgs/by-name/fc/fcppt/package.nix
+++ b/pkgs/by-name/fc/fcppt/package.nix
@@ -4,23 +4,23 @@
   fetchFromGitHub,
   cmake,
   boost,
-  catch2,
+  catch2_3,
 }:
 stdenv.mkDerivation rec {
   pname = "fcppt";
-  version = "4.2.1";
+  version = "5.0.0";
 
   src = fetchFromGitHub {
     owner = "freundlich";
     repo = "fcppt";
     rev = version;
-    sha256 = "1pcmi2ck12nanw1rnwf8lmyx85iq20897k6daxx3hw5f23j1kxv6";
+    hash = "sha256-8dBG6LdSngsutBboqb3WVVg3ylayoUYDOJV6p/ZFkoE=";
   };
 
   nativeBuildInputs = [ cmake ];
   buildInputs = [
     boost
-    catch2
+    catch2_3
   ];
 
   cmakeFlags = [

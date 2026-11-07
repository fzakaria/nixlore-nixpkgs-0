From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] throne: 1.3.2 -> 1.4.1
Date: Sat, 07 Nov 2026 00:18:02 +0000
Message-ID: <584212.patch.3ba24637a55d@nixpkgs.nixlore.dev>
In-Reply-To: <584212@nixpkgs.nixlore.dev>
References: <584212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584212/commits/3ba24637a55db72fed189d8a80a861bcf3a3aa08
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/throne/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/th/throne/package.nix b/pkgs/by-name/th/throne/package.nix
index 70f896671b24..ee977b1a40cb 100644
--- a/pkgs/by-name/th/throne/package.nix
+++ b/pkgs/by-name/th/throne/package.nix
@@ -21,20 +21,20 @@
   # To get the latest revision go to the rule-set branch and get the revision of the last commit
   # Link: https://github.com/throneproj/routeprofiles/tree/rule-set
   throne-srslist-info ? {
-    rev = "1aa995b5fc30c26b931a61171aea2ab49c3d1711";
-    hash = "sha256-jKYUjgxpE1zwcVv+9Fdj8H1QnPZpTzmzVsMfOMOKGFw=";
+    rev = "570200c88e2bdc691250b5bc9c9c0a0366e4cdfa";
+    hash = "sha256-UsYKYi2RFYfK+VsTYEbexWGo4HrT+VXWVWLWZsmKvmc=";
   },
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "throne";
-  version = "1.3.2";
+  version = "1.4.1";
 
   src = fetchFromGitHub {
     owner = "throneproj";
     repo = "Throne";
     tag = finalAttrs.version;
-    hash = "sha256-Jj8IVXUm+36sE/195DdrU2l/MpaN4WJtW3ST/j8xKVU=";
+    hash = "sha256-lTTdYcQN73eCkzRfzBovL1YaiXWD2iUKTNKGzTMlEV8=";
   };
 
   # NKR_ELEVATION_HINT contains spaces
@@ -120,7 +120,7 @@ stdenv.mkDerivation (finalAttrs: {
     # the main package has no tests, checkPhase would only rebuild all deps without -trimpath
     doCheck = false;
 
-    vendorHash = "sha256-NWTXF1f9yNxhzqgF9A7eYWCmGrJ2DV/z/wKW4Yf94ZA=";
+    vendorHash = "sha256-I6hcJl7KM5yquuE2YGrGDn6vaVH3kDRPeud6NpnlBbk=";
 
     nativeBuildInputs = [
       protobuf
@@ -157,7 +157,6 @@ stdenv.mkDerivation (finalAttrs: {
 
     tags = [
       "with_clash_api"
-      "with_gvisor"
       "with_quic"
       "with_wireguard"
       "with_utls"

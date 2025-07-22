From: "jakobkukla" <jakob.kukla@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] soapyuhd: 0.4.1 -> 0.4.1-unstable-2025-02-13
Date: Tue, 22 Jul 2025 23:24:52 +0000
Message-ID: <427592.patch.08755e6ae195@nixpkgs.nixlore.dev>
In-Reply-To: <427592@nixpkgs.nixlore.dev>
References: <427592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427592/commits/08755e6ae19576c75ad0cd10fdbc6a4f83a71864
X-GitHub-Login: jakobkukla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream hasn't tagged a release since 0.4.1 (2020-09-21), and the request for a new tag (pothosware/SoapyUHD#63) has remained unanswered.
To unblock UHD 4.8 support (#427479), switch SoapyUHD versioning to "unstable" scheme based on git revisions.
---
 pkgs/by-name/so/soapyuhd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/so/soapyuhd/package.nix b/pkgs/by-name/so/soapyuhd/package.nix
index 722d41bb37cc..c3f57dc02081 100644
--- a/pkgs/by-name/so/soapyuhd/package.nix
+++ b/pkgs/by-name/so/soapyuhd/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation rec {
   pname = "soapyuhd";
-  version = "0.4.1";
+  version = "0.4.1-unstable-2025-02-13";
 
   src = fetchFromGitHub {
     owner = "pothosware";
     repo = "SoapyUHD";
-    rev = "soapy-uhd-${version}";
-    sha256 = "14rk9ap9ayks2ma6mygca08yfds9bgfmip8cvwl87l06hwhnlwhj";
+    rev = "6b521393cc45c66770f3d4bc69eac7dda982174c";
+    sha256 = "qg0mbw3S973cnok6tVx7Y38ijOQcJdHtPLi889uo7tI=";
   };
 
   nativeBuildInputs = [

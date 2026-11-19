From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.emsutil: 0.8.3-unstable-2026-08-03 -> 1.1.6-unstable-2026-11-18
Date: Thu, 19 Nov 2026 04:00:47 +0000
Message-ID: <590213.patch.23e804c53ad7@nixpkgs.nixlore.dev>
In-Reply-To: <590213@nixpkgs.nixlore.dev>
References: <590213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590213/commits/23e804c53ad73870daa973b4aa5d0245a766f805
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/emsutil/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/emsutil/default.nix b/pkgs/development/python-modules/emsutil/default.nix
index 3b57d73c8b4e..9d2da5892e35 100644
--- a/pkgs/development/python-modules/emsutil/default.nix
+++ b/pkgs/development/python-modules/emsutil/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "emsutil";
-  version = "0.8.3-unstable-2026-08-03";
+  version = "1.1.6-unstable-2026-11-18";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "FennisRobert";
     repo = "emsutil";
-    rev = "18449659ca374ba84f02709a0d245b6bebb8ddb6";
-    hash = "sha256-9kyEBNKKP9Dz6s1svzq6C3ow27jV+zwz2M82gJndZsg=";
+    rev = "6a0fe52c9d1ae2b0a41b2d2a6289530eaf60f9ad";
+    hash = "sha256-PhRCiedsmjFPKjhfNlnOT7+o3eJEFzpxf+NqBe9eveI=";
   };
 
   build-system = [

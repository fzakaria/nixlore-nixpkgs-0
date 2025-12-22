From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.sdbus: 0.14.1.post0 -> 0.14.2
Date: Mon, 22 Dec 2025 18:28:26 +0000
Message-ID: <473382.patch.0e3a70315ff7@nixpkgs.nixlore.dev>
In-Reply-To: <473382@nixpkgs.nixlore.dev>
References: <473382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473382/commits/0e3a70315ff7dff67b2aa895f6130cc8313ff18d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sdbus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sdbus/default.nix b/pkgs/development/python-modules/sdbus/default.nix
index 73e56df93037..f94786379a0a 100644
--- a/pkgs/development/python-modules/sdbus/default.nix
+++ b/pkgs/development/python-modules/sdbus/default.nix
@@ -8,7 +8,7 @@
 
 let
   pname = "sdbus";
-  version = "0.14.1.post0";
+  version = "0.14.2";
 in
 buildPythonPackage {
   format = "setuptools";
@@ -19,7 +19,7 @@ buildPythonPackage {
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-rjkVqz4/ChFmMuHlh235krlSnoKwtJIAbrIvh5Htbes=";
+    hash = "sha256-T10TsZbh4d41MR67JWOjLeeRRRow9bmkiUUouph2ZBI=";
   };
 
   meta = {

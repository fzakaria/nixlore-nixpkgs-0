From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gps3: unstable-2017-11-01 -> 0.20
Date: Sun, 24 Aug 2025 00:25:26 +0000
Message-ID: <436317.patch.2b17fde619d7@nixpkgs.nixlore.dev>
In-Reply-To: <436317@nixpkgs.nixlore.dev>
References: <436317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436317/commits/2b17fde619d7974c8d56ab59f9655239545b32fe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gps3/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/gps3/default.nix b/pkgs/development/python-modules/gps3/default.nix
index 972c73da8224..76a060e52c2b 100644
--- a/pkgs/development/python-modules/gps3/default.nix
+++ b/pkgs/development/python-modules/gps3/default.nix
@@ -6,7 +6,7 @@
 
 buildPythonPackage {
   pname = "gps3";
-  version = "unstable-2017-11-01";
+  version = "0.20";
   format = "setuptools";
 
   src = fetchFromGitHub {

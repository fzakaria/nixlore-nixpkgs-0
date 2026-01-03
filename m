From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.samsungtvws: 2.7.2 -> 3.0.0
Date: Sat, 03 Jan 2026 18:07:14 +0000
Message-ID: <476665.patch.3c272672aebd@nixpkgs.nixlore.dev>
In-Reply-To: <476665@nixpkgs.nixlore.dev>
References: <476665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476665/commits/3c272672aebdeb67df91aa2e12d065233fbcab42
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/samsungtvws/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/samsungtvws/default.nix b/pkgs/development/python-modules/samsungtvws/default.nix
index 3e98ebed75f1..e8ac0c1d0cc0 100644
--- a/pkgs/development/python-modules/samsungtvws/default.nix
+++ b/pkgs/development/python-modules/samsungtvws/default.nix
@@ -27,14 +27,14 @@
 
 buildPythonPackage rec {
   pname = "samsungtvws";
-  version = "2.7.2";
+  version = "3.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "xchwarze";
     repo = "samsung-tv-ws-api";
     tag = "v${version}";
-    hash = "sha256-CU59Kg8kSEE71x6wifCKCaVFdaMftodtkrAOpD+qvWY=";
+    hash = "sha256-eK6tnBgnLHC4i4r41dp3V5V5zI1V40cWtcXRZBDgPKk=";
   };
 
   patches = [

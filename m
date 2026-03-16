From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.proton-vpn-daemon: 0.13.5 -> 0.13.6
Date: Mon, 16 Mar 2026 01:08:07 +0000
Message-ID: <500260.patch.6647aefb7f1e@nixpkgs.nixlore.dev>
In-Reply-To: <500260@nixpkgs.nixlore.dev>
References: <500260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500260/commits/6647aefb7f1e7f679c2adcd61256cfebc1995321
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/proton-vpn-daemon/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/proton-vpn-daemon/default.nix b/pkgs/development/python-modules/proton-vpn-daemon/default.nix
index 0e122ce9fa0d..eeee850659eb 100644
--- a/pkgs/development/python-modules/proton-vpn-daemon/default.nix
+++ b/pkgs/development/python-modules/proton-vpn-daemon/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "proton-vpn-daemon";
-  version = "0.13.5";
+  version = "0.13.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ProtonVPN";
     repo = "proton-vpn-daemon";
     tag = "v${version}";
-    hash = "sha256-pLLMXRMzPyfEA3YVNRHfhQAbK4YdwTWbVpeVkSeqAiI=";
+    hash = "sha256-HlRxTBLiuboKvMTL3NgX7i/fMBvJqIB4O12tJX1Lv9U=";
   };
 
   build-system = [

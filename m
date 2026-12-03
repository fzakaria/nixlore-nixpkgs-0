From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.oic: 1.7.0 -> 1.8.0
Date: Thu, 03 Dec 2026 09:33:01 +0000
Message-ID: <597005.patch.74f0a4c4d5f8@nixpkgs.nixlore.dev>
In-Reply-To: <597005@nixpkgs.nixlore.dev>
References: <597005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597005/commits/74f0a4c4d5f8e72fff7675f54692f8faaf14dadf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/oic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/oic/default.nix b/pkgs/development/python-modules/oic/default.nix
index 3d222a196417..90b13026cd39 100644
--- a/pkgs/development/python-modules/oic/default.nix
+++ b/pkgs/development/python-modules/oic/default.nix
@@ -25,14 +25,14 @@
 
 buildPythonPackage rec {
   pname = "oic";
-  version = "1.7.0";
+  version = "1.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "CZ-NIC";
     repo = "pyoidc";
     tag = version;
-    hash = "sha256-7qEK1HWLEGCKu+gDAfbyT1a+sM9fVOfjtkqZ33GWv6U=";
+    hash = "sha256-QEEuCjtUgkjJSaR+s8mNzP75QeWwQV8sb/eMqm/FBXE=";
   };
 
   build-system = [

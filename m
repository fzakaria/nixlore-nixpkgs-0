From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bitmath: 1.3.3.1 -> 1.4.0.1
Date: Mon, 20 Apr 2026 23:30:10 +0000
Message-ID: <511910.patch.c829f4a9f731@nixpkgs.nixlore.dev>
In-Reply-To: <511910@nixpkgs.nixlore.dev>
References: <511910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511910/commits/c829f4a9f731efa0a89e2d2f34b1e338c53965d7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bitmath/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bitmath/default.nix b/pkgs/development/python-modules/bitmath/default.nix
index 52213081e0f5..569ce7977c1f 100644
--- a/pkgs/development/python-modules/bitmath/default.nix
+++ b/pkgs/development/python-modules/bitmath/default.nix
@@ -10,12 +10,12 @@
 
 buildPythonPackage rec {
   pname = "bitmath";
-  version = "1.3.3.1";
+  version = "1.4.0.1";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "293325f01e65defe966853111df11d39215eb705a967cb115851da8c4cfa3eb8";
+    sha256 = "sha256-fmSh5xYYh+JU27kQlC4mX+hApM8M7eTimh2pdUtzNOg=";
   };
 
   nativeCheckInputs = [

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.adbc-driver-flightsql: 1.12.0 -> 1.13.0
Date: Wed, 04 Nov 2026 01:52:33 +0000
Message-ID: <582955.patch.c71202f8cd15@nixpkgs.nixlore.dev>
In-Reply-To: <582955@nixpkgs.nixlore.dev>
References: <582955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582955/commits/c71202f8cd157bc3359df14629dd93b0ee0ee259
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/adbc-driver-flightsql/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/adbc-driver-flightsql/default.nix b/pkgs/development/python-modules/adbc-driver-flightsql/default.nix
index 703d2fca23b3..a251b30a7420 100644
--- a/pkgs/development/python-modules/adbc-driver-flightsql/default.nix
+++ b/pkgs/development/python-modules/adbc-driver-flightsql/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "adbc-driver-flightsql";
-  version = "1.12.0";
+  version = "1.13.0";
   pyproject = true;
   __structuredAttrs = true;
 
   src = fetchPypi {
     pname = "adbc_driver_flightsql";
     inherit (finalAttrs) version;
-    hash = "sha256-MA9ngB6gFleODEu3mPwrkCTkBc/dP3n9d+N0gaV2fkU=";
+    hash = "sha256-sGer82TlJTwDPOht0fgxnrR4DSZu3cmzZssaEUna+cE=";
   };
 
   build-system = [

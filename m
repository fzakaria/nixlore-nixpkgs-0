From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.adbc-driver-flightsql: use finalAttrs.version in fetchPypi
Date: Wed, 25 Nov 2026 15:57:42 +0000
Message-ID: <593142.patch.d25d7a4c9e74@nixpkgs.nixlore.dev>
In-Reply-To: <593142@nixpkgs.nixlore.dev>
References: <593142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593142/commits/d25d7a4c9e749eb1a738ed0b100a87a46a7e7007
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/adbc-driver-flightsql/default.nix            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/adbc-driver-flightsql/default.nix b/pkgs/development/python-modules/adbc-driver-flightsql/default.nix
index 09d95edbccbc..c87c66084915 100644
--- a/pkgs/development/python-modules/adbc-driver-flightsql/default.nix
+++ b/pkgs/development/python-modules/adbc-driver-flightsql/default.nix
@@ -22,7 +22,7 @@ buildPythonPackage (finalAttrs: {
   # nixpkgs-update: no auto update
   src = fetchPypi {
     pname = "adbc_driver_flightsql";
-    inherit (finalAttrs) version;
+    version = finalAttrs.version;
     hash = "sha256-sGer82TlJTwDPOht0fgxnrR4DSZu3cmzZssaEUna+cE=";
   };
 

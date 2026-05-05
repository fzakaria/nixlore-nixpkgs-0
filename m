From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.coapthon3: 1.0.2 -> 1.01
Date: Tue, 05 May 2026 01:01:00 +0000
Message-ID: <516697.patch.15fdc99f4a09@nixpkgs.nixlore.dev>
In-Reply-To: <516697@nixpkgs.nixlore.dev>
References: <516697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516697/commits/15fdc99f4a09c4ba1296aefceec3d055870e0d1e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/coapthon3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/coapthon3/default.nix b/pkgs/development/python-modules/coapthon3/default.nix
index 283633f6d04f..b859c974f68d 100644
--- a/pkgs/development/python-modules/coapthon3/default.nix
+++ b/pkgs/development/python-modules/coapthon3/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage rec {
   pname = "coapthon3";
-  version = "1.0.2";
+  version = "1.01";
   format = "setuptools";
   disabled = isPy27;
 
@@ -16,7 +16,7 @@ buildPythonPackage rec {
     owner = "Tanganelli";
     repo = "CoAPthon3";
     rev = version;
-    hash = "sha256-9QApoPUu3XFZY/lgjAsf5r2StFiRtUd1UXWDrzYUh6w=";
+    hash = "sha256-t49e3vJMIkq8Vs5AFABcZgr3iE8sWS7QEEfz21vv5NY=";
   };
 
   propagatedBuildInputs = [ cachetools ];

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyx: 0.17 -> 0.18
Date: Fri, 23 Oct 2026 10:09:32 +0000
Message-ID: <577744.patch.7b87465fa1d6@nixpkgs.nixlore.dev>
In-Reply-To: <577744@nixpkgs.nixlore.dev>
References: <577744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577744/commits/7b87465fa1d6f27468a07087877475d21e97b605
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyx/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyx/default.nix b/pkgs/development/python-modules/pyx/default.nix
index 958cc1c2e6e0..4a9c17e72a6e 100644
--- a/pkgs/development/python-modules/pyx/default.nix
+++ b/pkgs/development/python-modules/pyx/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage rec {
   pname = "pyx";
-  version = "0.17";
+  version = "0.18";
   format = "setuptools";
   disabled = !isPy3k;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-O8iqgJExVZ96XA4fESm0LHGt423wMyET9cV3k4SjmvE=";
+    hash = "sha256-lm2mtRhuBv04ScIQ2uksiOEgJ5wLvs/gO9o/dj6S18w=";
   };
 
   # No tests in archive

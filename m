From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.peakrdl-cheader: 1.0.0 -> 1.1.0
Date: Thu, 02 Apr 2026 17:58:29 +0000
Message-ID: <506073.patch.1c4b489bd0ee@nixpkgs.nixlore.dev>
In-Reply-To: <506073@nixpkgs.nixlore.dev>
References: <506073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506073/commits/1c4b489bd0eef1896202f5defa5c4f8ee9161c3b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/peakrdl-cheader/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/peakrdl-cheader/default.nix b/pkgs/development/python-modules/peakrdl-cheader/default.nix
index f3c6287ee576..20bb7b28c0aa 100644
--- a/pkgs/development/python-modules/peakrdl-cheader/default.nix
+++ b/pkgs/development/python-modules/peakrdl-cheader/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "peakrdl-cheader";
-  version = "1.0.0";
+  version = "1.1.0";
 
   pyproject = true;
 
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "SystemRDL";
     repo = "PeakRDL-cheader";
     tag = "v${version}";
-    hash = "sha256-1LxKGCea5ClKmrArl+CM6ZRpiTh2ThbYSe9TYYHjRlY=";
+    hash = "sha256-IPGNauPA9y1HNEbk3eEOog17++/gSJt+185i+DFb54U=";
   };
 
   build-system = [

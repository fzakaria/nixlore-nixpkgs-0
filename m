From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gcsa: 2.1.0 -> 2.6.0
Date: Fri, 29 Aug 2025 17:26:15 +0000
Message-ID: <438327.patch.7e712bfcc161@nixpkgs.nixlore.dev>
In-Reply-To: <438327@nixpkgs.nixlore.dev>
References: <438327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438327/commits/7e712bfcc16153c6b2a43a7c9d851914b4e6542f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gcsa/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gcsa/default.nix b/pkgs/development/python-modules/gcsa/default.nix
index c487881f92b4..96e7070e5e06 100644
--- a/pkgs/development/python-modules/gcsa/default.nix
+++ b/pkgs/development/python-modules/gcsa/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "gcsa";
-  version = "2.1.0";
+  version = "2.6.0";
   format = "setuptools";
   disabled = pythonOlder "3.6";
 
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "kuzmoyev";
     repo = "google-calendar-simple-api";
     rev = "v${version}";
-    hash = "sha256-Ye8mQSzgaEZx0vUpt5xiMrJTFh2AmSB7ZZlKaEj/YpM=";
+    hash = "sha256-I4IKuG9/4/JrEQ7PD1BwGFmCa1q3GOe4srHmpwt1OUU=";
   };
 
   propagatedBuildInputs = [

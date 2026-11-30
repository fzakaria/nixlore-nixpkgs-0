From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.py-opensonic: 10.4.1 -> 11.0.0
Date: Mon, 30 Nov 2026 12:07:31 +0000
Message-ID: <595534.patch.7faf6bad3900@nixpkgs.nixlore.dev>
In-Reply-To: <595534@nixpkgs.nixlore.dev>
References: <595534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595534/commits/7faf6bad3900a668ea46e1e0746f41b4e4beaaa6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/py-opensonic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/py-opensonic/default.nix b/pkgs/development/python-modules/py-opensonic/default.nix
index cac51984f97c..6eeaf439f9c8 100644
--- a/pkgs/development/python-modules/py-opensonic/default.nix
+++ b/pkgs/development/python-modules/py-opensonic/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "py-opensonic";
-  version = "10.4.1";
+  version = "11.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "khers";
     repo = "py-opensonic";
     tag = "v${version}";
-    hash = "sha256-sC6dP6SBdgvDVAOlM0c91n8RYfV1kp5IHk8xGqL7kCQ=";
+    hash = "sha256-IxQJMLbeFDGjKqKAcp7udEnCH3ScYGxChYkS2RI7eWc=";
   };
 
   build-system = [ setuptools ];

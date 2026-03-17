From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ppscore: 1.3.0 -> 1.3.1
Date: Tue, 17 Mar 2026 10:41:09 +0000
Message-ID: <500691.patch.ed9987ef5228@nixpkgs.nixlore.dev>
In-Reply-To: <500691@nixpkgs.nixlore.dev>
References: <500691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500691/commits/ed9987ef522842116e62dc477b39fec7b142566f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ppscore/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ppscore/default.nix b/pkgs/development/python-modules/ppscore/default.nix
index b7b3e7b4e405..7f949bfd6bb4 100644
--- a/pkgs/development/python-modules/ppscore/default.nix
+++ b/pkgs/development/python-modules/ppscore/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "ppscore";
-  version = "1.3.0";
+  version = "1.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "8080labs";
     repo = "ppscore";
     tag = version;
-    hash = "sha256-gJStsL8fN17kvXO8EH/NHGIBelPknJzYw5WEvHsFooU=";
+    hash = "sha256-GhmyVWNWpEMNqXW808UhBHk1r6vOVibxKHVv5wWshLE=";
   };
 
   nativeBuildInputs = [

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.adjusttext: 1.3.0 -> 1.4.0
Date: Tue, 16 Jun 2026 11:31:22 +0000
Message-ID: <532289.patch.3c2465d4ee31@nixpkgs.nixlore.dev>
In-Reply-To: <532289@nixpkgs.nixlore.dev>
References: <532289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532289/commits/3c2465d4ee315f3bb52c9a9c6a8ea127a18176b5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/adjusttext/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/adjusttext/default.nix b/pkgs/development/python-modules/adjusttext/default.nix
index dd45d9ebbb08..7e67a9344451 100644
--- a/pkgs/development/python-modules/adjusttext/default.nix
+++ b/pkgs/development/python-modules/adjusttext/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "adjusttext";
-  version = "1.3.0";
+  version = "1.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Phlya";
     repo = "adjusttext";
     tag = "v${version}";
-    hash = "sha256-WMWT2os3ADQOc1ogoCFKBEWnb6/CxgtiWmY45bYomks=";
+    hash = "sha256-MzVyY5GKy41kaGnV234OHmokrUarrV3HCq5GnrdjibM=";
   };
 
   build-system = [

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.py-netgear-plus: 0.6.3 -> 0.6.4
Date: Sat, 18 Apr 2026 18:02:49 +0000
Message-ID: <511196.patch.894ee5a4f90b@nixpkgs.nixlore.dev>
In-Reply-To: <511196@nixpkgs.nixlore.dev>
References: <511196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511196/commits/894ee5a4f90b3a7967a04a31826c05a64b8b6bce
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ef1d762ff63b062f37c3ccfa04c7aa883570e2b2)
---
 pkgs/development/python-modules/py-netgear-plus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/py-netgear-plus/default.nix b/pkgs/development/python-modules/py-netgear-plus/default.nix
index a1a212a08863..14f4e2591caf 100644
--- a/pkgs/development/python-modules/py-netgear-plus/default.nix
+++ b/pkgs/development/python-modules/py-netgear-plus/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "py-netgear-plus";
-  version = "0.6.3";
+  version = "0.6.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "foxey";
     repo = "py-netgear-plus";
     tag = "v${version}";
-    hash = "sha256-hnaUvf4r279JKzIJVyZqf8Iypsi5FOEjwJir4/E+5Xs=";
+    hash = "sha256-UDy5kMfSrKXLsGTRLcYWqi7Mv1dtYSaIx+sy8PHipKE=";
   };
 
   build-system = [ hatchling ];

From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Revert "python3Packages.python-otcextensions: 0.32.29 -> 0.34.1"
Date: Mon, 22 Jun 2026 06:51:57 +0000
Message-ID: <534161.patch.ea306a7bc570@nixpkgs.nixlore.dev>
In-Reply-To: <534161@nixpkgs.nixlore.dev>
References: <534161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534161/commits/ea306a7bc57066e72f0ca98bd4d94ae0524c1ccf
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit de2406bdaf2f78d1a1a34e31e3a259328e84efb0.
Not-cherry-picked-because: reverting an erroneous backport
---
 .../python-modules/python-otcextensions/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-otcextensions/default.nix b/pkgs/development/python-modules/python-otcextensions/default.nix
index 851dfa1d5722..56b435ffc307 100644
--- a/pkgs/development/python-modules/python-otcextensions/default.nix
+++ b/pkgs/development/python-modules/python-otcextensions/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage rec {
   pname = "python-otcextensions";
-  version = "0.34.1";
+  version = "0.32.29";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "opentelekomcloud";
     repo = "python-otcextensions";
     tag = version;
-    hash = "sha256-zD7kvm1/GrhwokXK1I35g2HMD6kUU87MnmQ37GtSO2Q=";
+    hash = "sha256-hqxCnIfVJPnlwree0+kY9iXXjPMoGd06tVT+yT6rex8=";
   };
 
   env.PBR_VERSION = version;

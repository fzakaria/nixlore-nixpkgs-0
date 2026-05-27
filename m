From: "Vinetos" <contact+git@vinetos.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.python-otcextensions: 0.32.29 -> 0.34.1
Date: Wed, 27 May 2026 22:12:40 +0000
Message-ID: <525039.patch.de2406bdaf2f@nixpkgs.nixlore.dev>
In-Reply-To: <525039@nixpkgs.nixlore.dev>
References: <525039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525039/commits/de2406bdaf2f78d1a1a34e31e3a259328e84efb0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 109fd85d863082902b7692f7a7b68538f47bc077)
---
 .../python-modules/python-otcextensions/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-otcextensions/default.nix b/pkgs/development/python-modules/python-otcextensions/default.nix
index 56b435ffc307..851dfa1d5722 100644
--- a/pkgs/development/python-modules/python-otcextensions/default.nix
+++ b/pkgs/development/python-modules/python-otcextensions/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage rec {
   pname = "python-otcextensions";
-  version = "0.32.29";
+  version = "0.34.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "opentelekomcloud";
     repo = "python-otcextensions";
     tag = version;
-    hash = "sha256-hqxCnIfVJPnlwree0+kY9iXXjPMoGd06tVT+yT6rex8=";
+    hash = "sha256-zD7kvm1/GrhwokXK1I35g2HMD6kUU87MnmQ37GtSO2Q=";
   };
 
   env.PBR_VERSION = version;

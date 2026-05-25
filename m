From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.junos-eznc: 2.7.6 -> 2.8.3
Date: Mon, 25 May 2026 11:29:25 +0000
Message-ID: <523970.patch.69215935915d@nixpkgs.nixlore.dev>
In-Reply-To: <523970@nixpkgs.nixlore.dev>
References: <523970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523970/commits/69215935915d56b652869b2ac40c24ad9c1b9a02
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/junos-eznc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/junos-eznc/default.nix b/pkgs/development/python-modules/junos-eznc/default.nix
index d440d15fd188..a7d14736f35e 100644
--- a/pkgs/development/python-modules/junos-eznc/default.nix
+++ b/pkgs/development/python-modules/junos-eznc/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage rec {
   pname = "junos-eznc";
-  version = "2.7.6";
+  version = "2.8.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Juniper";
     repo = "py-junos-eznc";
     tag = version;
-    hash = "sha256-+bheNSRcFnq/07Y6BaTqsUAVxEQcdQwtz39cX1nKOBs=";
+    hash = "sha256-8O3VdTVnqJn2OSxhJ7SrMC1Jked8MNt2OTqoXbXr++g=";
   };
 
   build-system = [ setuptools ];

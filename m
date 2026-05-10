From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.persistent: 6.8 -> 6.9
Date: Sun, 10 May 2026 05:58:40 +0000
Message-ID: <518595.patch.f772b5b4026c@nixpkgs.nixlore.dev>
In-Reply-To: <518595@nixpkgs.nixlore.dev>
References: <518595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518595/commits/f772b5b4026c93bc922855341b260ea78af32702
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/persistent/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/persistent/default.nix b/pkgs/development/python-modules/persistent/default.nix
index c29719210587..c07a1601f133 100644
--- a/pkgs/development/python-modules/persistent/default.nix
+++ b/pkgs/development/python-modules/persistent/default.nix
@@ -15,12 +15,12 @@
 
 buildPythonPackage rec {
   pname = "persistent";
-  version = "6.8";
+  version = "6.9";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-LnzKobGrU0a+kDmAv3SsMB5ae+TmlJyTz58qcWrdixg=";
+    hash = "sha256-hXJ8PWOP+IMIeKv4Fqz6qMKIo7Nyq3e6SCNn66lw4rI=";
   };
 
   build-system = [ setuptools ];

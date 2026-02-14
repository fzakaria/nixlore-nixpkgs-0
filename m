From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.unicodedata2: 17.0.0 -> 17.0.1
Date: Sat, 14 Feb 2026 23:07:33 +0000
Message-ID: <490530.patch.d0c88d0d72dd@nixpkgs.nixlore.dev>
In-Reply-To: <490530@nixpkgs.nixlore.dev>
References: <490530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490530/commits/d0c88d0d72dd9609b3c9a8df39234be1fa22f9d3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/unicodedata2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/unicodedata2/default.nix b/pkgs/development/python-modules/unicodedata2/default.nix
index eb7473d69187..d4a809922cab 100644
--- a/pkgs/development/python-modules/unicodedata2/default.nix
+++ b/pkgs/development/python-modules/unicodedata2/default.nix
@@ -7,12 +7,12 @@
 
 buildPythonPackage rec {
   pname = "unicodedata2";
-  version = "17.0.0";
+  version = "17.0.1";
   format = "setuptools";
 
   src = fetchPypi {
     inherit version pname;
-    sha256 = "sha256-/6Lw1oNGQv6ZbTVuco2ohyAVM7tUCXSuesl15m7MDjo=";
+    sha256 = "sha256-15lD0VP19r++P1Wl7GEZhRhL2jf87bPsx1Mi2CrmrTs=";
   };
 
   nativeCheckInputs = [ pytestCheckHook ];

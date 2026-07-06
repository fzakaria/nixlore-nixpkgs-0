From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.micawber: 0.6.2 -> 0.8.0
Date: Mon, 06 Jul 2026 07:20:16 +0000
Message-ID: <538895.patch.a6037f14ab47@nixpkgs.nixlore.dev>
In-Reply-To: <538895@nixpkgs.nixlore.dev>
References: <538895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538895/commits/a6037f14ab479f7ebc444581956cd0995a968a1c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/micawber/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/micawber/default.nix b/pkgs/development/python-modules/micawber/default.nix
index 73cd5f642bf2..847d9f99bdcf 100644
--- a/pkgs/development/python-modules/micawber/default.nix
+++ b/pkgs/development/python-modules/micawber/default.nix
@@ -7,12 +7,12 @@
 
 buildPythonPackage rec {
   pname = "micawber";
-  version = "0.6.2";
+  version = "0.8.0";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-zATBml4Os2FbjNldWu/a1c3k9SphwS1FBxcn3+Ext2A=";
+    hash = "sha256-3u2qkRfFbH2AAwrFVm/cW1Kz62qfryuqaUCIltkJDSg=";
   };
 
   propagatedBuildInputs = [ beautifulsoup4 ];

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.zope-hookable: 8.2 -> 8.4
Date: Sat, 22 Aug 2026 00:13:07 +0000
Message-ID: <555246.patch.cf9fa246b566@nixpkgs.nixlore.dev>
In-Reply-To: <555246@nixpkgs.nixlore.dev>
References: <555246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555246/commits/cf9fa246b566b299106f4529418db5f03f2c1954
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zope-hookable/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zope-hookable/default.nix b/pkgs/development/python-modules/zope-hookable/default.nix
index 1f72a9914162..d2c5e42d54c9 100644
--- a/pkgs/development/python-modules/zope-hookable/default.nix
+++ b/pkgs/development/python-modules/zope-hookable/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "zope-hookable";
-  version = "8.2";
+  version = "8.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zopefoundation";
     repo = "zope.hookable";
     tag = version;
-    hash = "sha256-pryx55dzvg+6jSUj4avskTnGKe6w1HkEh6v6OOlHIXY=";
+    hash = "sha256-anEXKanN1MUdXTegBucPUED+BDYBWADMLI9BnltCoUk=";
   };
 
   build-system = [ setuptools ];

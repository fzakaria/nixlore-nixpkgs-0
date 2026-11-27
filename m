From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.publicsuffixlist: 1.1.2.20261125 -> 1.1.2.20261126
Date: Fri, 27 Nov 2026 07:17:25 +0000
Message-ID: <593994.patch.44b0342d400f@nixpkgs.nixlore.dev>
In-Reply-To: <593994@nixpkgs.nixlore.dev>
References: <593994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593994/commits/44b0342d400f08346588c69b15828714fba7e5db
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/publicsuffixlist/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/publicsuffixlist/default.nix b/pkgs/development/python-modules/publicsuffixlist/default.nix
index a4578618b31b..77864322613b 100644
--- a/pkgs/development/python-modules/publicsuffixlist/default.nix
+++ b/pkgs/development/python-modules/publicsuffixlist/default.nix
@@ -11,12 +11,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "publicsuffixlist";
-  version = "1.1.2.20261125";
+  version = "1.1.2.20261126";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-sbuEbRiSUzMgklwUn9YdLD0u95S2OWGPsRAvRX688hs=";
+    hash = "sha256-umw+imd4rvZ2/jy8DJYT2n6xYxm3mXnsj7zNjGQI9cw=";
   };
 
   postPatch = ''

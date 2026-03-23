From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bindep: 2.13.0 -> 2.14.0
Date: Mon, 23 Mar 2026 00:22:52 +0000
Message-ID: <502353.patch.fe007cc653bd@nixpkgs.nixlore.dev>
In-Reply-To: <502353@nixpkgs.nixlore.dev>
References: <502353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502353/commits/fe007cc653bd308fc7b7c70ff639e807f05c0be1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bindep/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bindep/default.nix b/pkgs/development/python-modules/bindep/default.nix
index c165d6935157..2875a3263502 100644
--- a/pkgs/development/python-modules/bindep/default.nix
+++ b/pkgs/development/python-modules/bindep/default.nix
@@ -14,12 +14,12 @@
 
 buildPythonPackage rec {
   pname = "bindep";
-  version = "2.13.0";
+  version = "2.14.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-33VkdT5YMDO7ETM4FQ13JUAUW00YmkgB7FaiW17eUFA=";
+    hash = "sha256-DIBMfkjdF9skyzkSGt5xcfaE+0Y8iqAdAzjNEdJUNko=";
   };
 
   env.PBR_VERSION = version;

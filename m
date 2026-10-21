From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.conjure-python-client: 3.3.0 -> 3.4.0
Date: Wed, 21 Oct 2026 23:18:43 +0000
Message-ID: <577105.patch.7ae85cb590fd@nixpkgs.nixlore.dev>
In-Reply-To: <577105@nixpkgs.nixlore.dev>
References: <577105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577105/commits/7ae85cb590fdca0ae8b092cb787a7d0c0dfb5e57
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/conjure-python-client/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/conjure-python-client/default.nix b/pkgs/development/python-modules/conjure-python-client/default.nix
index 971f1fd317de..885f45f3dbb4 100644
--- a/pkgs/development/python-modules/conjure-python-client/default.nix
+++ b/pkgs/development/python-modules/conjure-python-client/default.nix
@@ -9,7 +9,7 @@
 }:
 
 buildPythonPackage rec {
-  version = "3.3.0";
+  version = "3.4.0";
   pname = "conjure-python-client";
   pyproject = true;
 
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     owner = "palantir";
     repo = "conjure-python-client";
     tag = version;
-    hash = "sha256-z6+790fFpI7uYI6O4MXnCOZc/o96r2f8ttj+IsXStYI=";
+    hash = "sha256-qkViyijErn9oxw6vMpwduUiVMP+46Nteyw1c7jSe2NA=";
   };
 
   # https://github.com/palantir/conjure-python-client/blob/3.0.0/setup.py#L57

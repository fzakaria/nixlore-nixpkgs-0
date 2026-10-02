From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.uhi: 1.1.1 -> 1.2.0
Date: Fri, 02 Oct 2026 18:43:13 +0000
Message-ID: <569541.patch.31890ec590cb@nixpkgs.nixlore.dev>
In-Reply-To: <569541@nixpkgs.nixlore.dev>
References: <569541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569541/commits/31890ec590cbc6779635e6688b67f3d1f0c98630
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/uhi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/uhi/default.nix b/pkgs/development/python-modules/uhi/default.nix
index 54274af4aa4c..e656b1fc617e 100644
--- a/pkgs/development/python-modules/uhi/default.nix
+++ b/pkgs/development/python-modules/uhi/default.nix
@@ -19,12 +19,12 @@
 
 buildPythonPackage rec {
   pname = "uhi";
-  version = "1.1.1";
+  version = "1.2.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-05xNwWLWkby0Q1KanPX+mbEeFKOHzfgoQVTMJYcNL/A=";
+    hash = "sha256-PCkr94hKfD815ofpLcdWQH5XXRnBXJ+ZyBl6FvtnCMI=";
   };
 
   build-system = [

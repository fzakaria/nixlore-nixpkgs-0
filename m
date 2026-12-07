From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioairzone-cloud: 0.7.4 -> 0.7.5
Date: Mon, 07 Dec 2026 15:01:20 +0000
Message-ID: <598792.patch.b1203b5bfdde@nixpkgs.nixlore.dev>
In-Reply-To: <598792@nixpkgs.nixlore.dev>
References: <598792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598792/commits/b1203b5bfdde3af68ec30fdf29e957fc9ca5e549
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioairzone-cloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioairzone-cloud/default.nix b/pkgs/development/python-modules/aioairzone-cloud/default.nix
index 835cbb33e0a6..d77b7c24bcc8 100644
--- a/pkgs/development/python-modules/aioairzone-cloud/default.nix
+++ b/pkgs/development/python-modules/aioairzone-cloud/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "aioairzone-cloud";
-  version = "0.7.4";
+  version = "0.7.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Noltari";
     repo = "aioairzone-cloud";
     tag = version;
-    hash = "sha256-wqKUjXeyauWCSeA12u1D1lP+GnWcCy/yNzDNaHsxby8=";
+    hash = "sha256-l9CSM2IVx4gFwDWNl7u2sJEKs8BvuU2ykIpjoB5Qdlo=";
   };
 
   build-system = [ setuptools ];

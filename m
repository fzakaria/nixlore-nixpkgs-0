From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyelectra: 1.2.14 -> 2.1.0
Date: Mon, 07 Dec 2026 11:51:48 +0000
Message-ID: <598731.patch.5f4bcb6273b8@nixpkgs.nixlore.dev>
In-Reply-To: <598731@nixpkgs.nixlore.dev>
References: <598731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598731/commits/5f4bcb6273b8c33fed69240035d5e15fd73e0248
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyelectra/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyelectra/default.nix b/pkgs/development/python-modules/pyelectra/default.nix
index 201de2b0c55e..01aecac85893 100644
--- a/pkgs/development/python-modules/pyelectra/default.nix
+++ b/pkgs/development/python-modules/pyelectra/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyelectra";
-  version = "1.2.14";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jafar-atili";
     repo = "pyelectra";
     tag = finalAttrs.version;
-    hash = "sha256-Z07v5sj+HkTNA7DIHRBeYjJgSUy2k3R+3bbBFW9RrOE=";
+    hash = "sha256-GLnRcastKEqx30GsGhveQ+QPJWqtgr4uQ0Z1fmJJ3xI=";
   };
 
   build-system = [ setuptools ];

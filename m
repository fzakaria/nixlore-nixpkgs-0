From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.whool: 1.3 -> 1.3.1
Date: Fri, 16 Oct 2026 06:45:29 +0000
Message-ID: <574731.patch.a22ca455552b@nixpkgs.nixlore.dev>
In-Reply-To: <574731@nixpkgs.nixlore.dev>
References: <574731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574731/commits/a22ca455552b8fabbc147a3fcb275dbebe886920
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/whool/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/whool/default.nix b/pkgs/development/python-modules/whool/default.nix
index 229615d56113..c4d5debf025c 100644
--- a/pkgs/development/python-modules/whool/default.nix
+++ b/pkgs/development/python-modules/whool/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "whool";
-  version = "1.3";
+  version = "1.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sbidoul";
     repo = "whool";
     tag = "v${version}";
-    hash = "sha256-vY7MPTBjNy3LY29k0MjMDnPiU7l9lUvPvTCrji8A5Cw=";
+    hash = "sha256-mzkU8P+NAyDsVFfcAvWQi+ZYCiM34ZCO6H+qz4SZGfg=";
   };
 
   build-system = [ hatch-vcs ];

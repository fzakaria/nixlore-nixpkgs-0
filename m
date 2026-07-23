From: "Infinidoge" <infinidoge@inx.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] xonsh.xontribs.xontrib-abbrevs: 0.1.0 -> 0.1.1
Date: Thu, 23 Jul 2026 19:15:01 +0000
Message-ID: <544985.patch.121e45c2ea2d@nixpkgs.nixlore.dev>
In-Reply-To: <544985@nixpkgs.nixlore.dev>
References: <544985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544985/commits/121e45c2ea2da3afaa28615dae2dcd3f5dd64513
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../xo/xonsh/xontribs/xontrib-abbrevs/default.nix        | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/xo/xonsh/xontribs/xontrib-abbrevs/default.nix b/pkgs/by-name/xo/xonsh/xontribs/xontrib-abbrevs/default.nix
index d276a84fbf9c..a0e652c68400 100644
--- a/pkgs/by-name/xo/xonsh/xontribs/xontrib-abbrevs/default.nix
+++ b/pkgs/by-name/xo/xonsh/xontribs/xontrib-abbrevs/default.nix
@@ -15,21 +15,16 @@
 
 buildPythonPackage rec {
   pname = "xontrib-abbrevs";
-  version = "0.1.0";
+  version = "0.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "xonsh";
     repo = "xontrib-abbrevs";
     tag = "v${version}";
-    hash = "sha256-JxH5b2ey99tvHXSUreU5r6fS8nko4RrS/1c8psNbJNc=";
+    hash = "sha256-xJUSbYo/+RFFCHenDEybVNxpOrEqSkU3eAaI+TNTmQI=";
   };
 
-  prePatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail '"xonsh>=0.17", ' ""
-  '';
-
   build-system = [
     setuptools
     setuptools-scm

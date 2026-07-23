From: "Infinidoge" <infinidoge@inx.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] xonsh.xontribs.xontrib-fish-completer: 0.0.1 -> 0.0.3
Date: Thu, 23 Jul 2026 19:15:02 +0000
Message-ID: <544985.patch.43498fa58957@nixpkgs.nixlore.dev>
In-Reply-To: <544985@nixpkgs.nixlore.dev>
References: <544985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544985/commits/43498fa58957a64b509fb90d291cb80754a77ed9
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../xo/xonsh/xontribs/xontrib-fish-completer/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/xo/xonsh/xontribs/xontrib-fish-completer/default.nix b/pkgs/by-name/xo/xonsh/xontribs/xontrib-fish-completer/default.nix
index 71a9beacaf82..d1c565e10f62 100644
--- a/pkgs/by-name/xo/xonsh/xontribs/xontrib-fish-completer/default.nix
+++ b/pkgs/by-name/xo/xonsh/xontribs/xontrib-fish-completer/default.nix
@@ -13,21 +13,16 @@
 
 buildPythonPackage rec {
   pname = "xontrib-fish-completer";
-  version = "0.0.1";
+  version = "0.0.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "xonsh";
     repo = "xontrib-fish-completer";
     tag = version;
-    hash = "sha256-PhhdZ3iLPDEIG9uDeR5ctJ9zz2+YORHBhbsiLrJckyA=";
+    hash = "sha256-9S0Gj1CQxuX1mGL1+4Xyyld/NHUYUi7DJ424lUlExVc=";
   };
 
-  prePatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail '"xonsh>=0.12.5"' ""
-  '';
-
   build-system = [
     setuptools
   ];

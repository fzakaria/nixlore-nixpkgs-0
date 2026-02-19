From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/50] python3Packages.pyerfa: move env vars into env for structuredAttrs
Date: Thu, 19 Feb 2026 21:40:28 +0000
Message-ID: <492257.patch.d84d7628a846@nixpkgs.nixlore.dev>
In-Reply-To: <492257@nixpkgs.nixlore.dev>
References: <492257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492257/commits/d84d7628a8466e64cd33d26bc548aa5eaa692bd8
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyerfa/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyerfa/default.nix b/pkgs/development/python-modules/pyerfa/default.nix
index 0f3da6940a6d..5ed9dab2a770 100644
--- a/pkgs/development/python-modules/pyerfa/default.nix
+++ b/pkgs/development/python-modules/pyerfa/default.nix
@@ -38,7 +38,7 @@ buildPythonPackage rec {
   '';
 
   # See https://github.com/liberfa/pyerfa/issues/112#issuecomment-1721197483
-  NIX_CFLAGS_COMPILE = "-O2";
+  env.NIX_CFLAGS_COMPILE = "-O2";
   nativeCheckInputs = [
     pytestCheckHook
     pytest-doctestplus

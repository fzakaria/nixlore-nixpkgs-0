From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/50] python3Packages.svgdigitizer: move env vars into env for structuredAttrs
Date: Thu, 19 Feb 2026 21:40:41 +0000
Message-ID: <492257.patch.b3750ae17a71@nixpkgs.nixlore.dev>
In-Reply-To: <492257@nixpkgs.nixlore.dev>
References: <492257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492257/commits/b3750ae17a71b920d89f0abc7b517266559f692f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/svgdigitizer/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/svgdigitizer/default.nix b/pkgs/development/python-modules/svgdigitizer/default.nix
index 99e363c86928..1e44d9a5f7d7 100644
--- a/pkgs/development/python-modules/svgdigitizer/default.nix
+++ b/pkgs/development/python-modules/svgdigitizer/default.nix
@@ -59,7 +59,7 @@ buildPythonPackage rec {
     svgwrite
   ];
   # https://github.com/echemdb/svgdigitizer/issues/252
-  MPLBACKEND = "Agg";
+  env.MPLBACKEND = "Agg";
 
   nativeCheckInputs = [
     pytestCheckHook

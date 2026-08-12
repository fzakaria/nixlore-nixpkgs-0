From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.scipy: drop support
Date: Wed, 12 Aug 2026 12:57:13 +0000
Message-ID: <551876.patch.5c6da2a95b59@nixpkgs.nixlore.dev>
In-Reply-To: <551876@nixpkgs.nixlore.dev>
References: <551876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551876/commits/5c6da2a95b59b1ef5fd733ce0ca46481a5b4e2e1
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scipy/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
index 967f0f49c7a4..a8379ec907e8 100644
--- a/pkgs/development/python-modules/scipy/default.nix
+++ b/pkgs/development/python-modules/scipy/default.nix
@@ -131,10 +131,6 @@ buildPythonPackage (finalAttrs: {
     "test_hyp0f1_gh5764"
     "test_simple_det_shapes_real_complex"
   ]
-  ++ lib.optionals (python.isPy311) [
-    # https://github.com/scipy/scipy/issues/22789 Observed only with Python 3.11
-    "test_funcs"
-  ]
   ++ lib.optionals (python.isPy312) [
     # failure caused by the inconsistent RNG implementation across python versions
     # https://github.com/NixOS/nixpkgs/issues/547063

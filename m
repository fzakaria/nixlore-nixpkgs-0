From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/50] python3Packages.tinycss: move env vars into env for structuredAttrs
Date: Thu, 19 Feb 2026 21:40:43 +0000
Message-ID: <492257.patch.4d9267245e57@nixpkgs.nixlore.dev>
In-Reply-To: <492257@nixpkgs.nixlore.dev>
References: <492257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492257/commits/4d9267245e5700074936f78f514be405ff30c3ef
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tinycss/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/tinycss/default.nix b/pkgs/development/python-modules/tinycss/default.nix
index d1023487c715..5419f93a0010 100644
--- a/pkgs/development/python-modules/tinycss/default.nix
+++ b/pkgs/development/python-modules/tinycss/default.nix
@@ -36,7 +36,7 @@ buildPythonPackage rec {
   '';
 
   # Disable Cython tests
-  TINYCSS_SKIP_SPEEDUPS_TESTS = true;
+  env.TINYCSS_SKIP_SPEEDUPS_TESTS = true;
 
   pythonImportsCheck = [ "tinycss" ];
 

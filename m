From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] glitchtip.glitchtip-rust: 0.9.0 -> 0.11.0
Date: Tue, 10 Nov 2026 02:04:01 +0000
Message-ID: <585863.patch.97461a4ea574@nixpkgs.nixlore.dev>
In-Reply-To: <585863@nixpkgs.nixlore.dev>
References: <585863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585863/commits/97461a4ea57483ba794fed6577301eac93f045ba
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/glitchtip/glitchtip-rust/-/compare/v0.9.0...v0.11.0

Changelog: https://gitlab.com/glitchtip/glitchtip-rust/-/tags/v0.11.0
---
 pkgs/by-name/gl/glitchtip/glitchtip-rust.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gl/glitchtip/glitchtip-rust.nix b/pkgs/by-name/gl/glitchtip/glitchtip-rust.nix
index 942888526557..884fcfdde076 100644
--- a/pkgs/by-name/gl/glitchtip/glitchtip-rust.nix
+++ b/pkgs/by-name/gl/glitchtip/glitchtip-rust.nix
@@ -11,19 +11,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "glitchtip-rust";
-  version = "0.9.0";
+  version = "0.11.0";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "glitchtip";
     repo = "glitchtip-rust";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XQoJJ3w1HTyOtzjnsU2OD2IkOMLUSvIf+9Xd0sF9s5E=";
+    hash = "sha256-m3MgInmxcDW/kB9EfbpmrM7pWzw/RlmEpoRQwcmWGdQ=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-vXRcONfyrHCjcdfjHjpauoRTgiqcHgkBsNIS6VDPWpo=";
+    hash = "sha256-BcAoRg1JStwMleGoSE214cbHMjIg1v62Q+TYooWzS5Y=";
   };
 
   nativeBuildInputs = [

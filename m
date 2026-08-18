From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] owl-lisp: 0.2.2 -> 0.2.1
Date: Tue, 18 Aug 2026 15:18:12 +0000
Message-ID: <553967.patch.9114b36af9fa@nixpkgs.nixlore.dev>
In-Reply-To: <553967@nixpkgs.nixlore.dev>
References: <553967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553967/commits/9114b36af9fa33b34053ffdf603c8d02879dfa3f
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ow/owl-lisp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ow/owl-lisp/package.nix b/pkgs/by-name/ow/owl-lisp/package.nix
index 92b3245ab1b8..074d44706c20 100644
--- a/pkgs/by-name/ow/owl-lisp/package.nix
+++ b/pkgs/by-name/ow/owl-lisp/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "owl-lisp";
-  version = "0.2.2";
+  version = "0.2.1";
 
   src = fetchFromGitLab {
     owner = "owl-lisp";
     repo = "owl";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-GfvOkYLo8fgAvGuUa59hDy+sWJSwyntwqMO8TAK/lUo=";
+    hash = "sha256-TQOj3DYmzFT4ClZ/sBAOs5XJWRgGTaVQjH+8JotSb1A=";
   };
 
   nativeBuildInputs = [

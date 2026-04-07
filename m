From: "Sapi" <144389458+tree-sapii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libsForQt5.libopenshot: 0.4.0 -> 0.6.0
Date: Tue, 07 Apr 2026 03:12:13 +0000
Message-ID: <507464.patch.5ea9bb508241@nixpkgs.nixlore.dev>
In-Reply-To: <507464@nixpkgs.nixlore.dev>
References: <507464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507464/commits/5ea9bb5082419b76850f9340771d40dd4e1ca1a3
X-GitHub-Login: tree-sapii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libopenshot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libopenshot/default.nix b/pkgs/development/libraries/libopenshot/default.nix
index 841190c1fc90..897a15ad526d 100644
--- a/pkgs/development/libraries/libopenshot/default.nix
+++ b/pkgs/development/libraries/libopenshot/default.nix
@@ -21,13 +21,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libopenshot";
-  version = "0.4.0";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "OpenShot";
     repo = "libopenshot";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-zroTnJRYIIglhha6jQvaVNTgnIV6kUWcu7s5zEvgH6Q=";
+    hash = "sha256-d4F1cJApeklDYJhXZz127CbNbvOnZCfrdM49ceMv+Qc=";
   };
 
   patches = lib.optionals stdenv.hostPlatform.isDarwin [

From: "jhtrace" <223092566+jhtrace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uni-algo: 1.2.0 -> 1.7.0
Date: Wed, 09 Dec 2026 04:25:12 +0000
Message-ID: <599687.patch.8ad31bbdd625@nixpkgs.nixlore.dev>
In-Reply-To: <599687@nixpkgs.nixlore.dev>
References: <599687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599687/commits/8ad31bbdd62507c1c08ddd064414dcdd34d3a59f
X-GitHub-Login: jhtrace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/uni-algo/package.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/un/uni-algo/package.nix b/pkgs/by-name/un/uni-algo/package.nix
index 28fd1be95fe5..9f4fe1771262 100644
--- a/pkgs/by-name/un/uni-algo/package.nix
+++ b/pkgs/by-name/un/uni-algo/package.nix
@@ -7,21 +7,25 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "uni-algo";
-  version = "1.2.0";
+  version = "1.7.0";
 
   src = fetchFromGitHub {
-    owner = "uni-algo";
+    owner = "jhtrace";
     repo = "uni-algo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IyQrL/DWDj87GplSGJC4iQJAzNURLh9TRko5l+EIfuU=";
+    hash = "sha256-Vqpb5w+abpn0ayUi2IZiwQqKi3VbV52rbXDE0DxfyAw=";
   };
 
   nativeBuildInputs = [ cmake ];
 
   meta = {
     description = "Unicode Algorithms Implementation for C/C++";
-    homepage = "https://github.com/uni-algo/uni-algo";
-    license = lib.licenses.mit;
+    homepage = "https://github.com/jhtrace/uni-algo";
+    license = with lib.licenses; [
+      mit
+      unlicense
+      unicode-30
+    ];
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ typedrat ];
   };

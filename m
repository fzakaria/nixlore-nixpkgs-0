From: "Adam Colwell" <adam@colwell.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] larksuite: 7.59.12 -> 7.62.9
Date: Fri, 20 Feb 2026 06:28:44 +0000
Message-ID: <492376.patch.e40395fafeeb@nixpkgs.nixlore.dev>
In-Reply-To: <492376@nixpkgs.nixlore.dev>
References: <492376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492376/commits/e40395fafeeba4bd0abb4edb3325d5801e38afc3
X-GitHub-Login: adamcolwell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/larksuite/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/la/larksuite/package.nix b/pkgs/by-name/la/larksuite/package.nix
index d14d736ac61f..5a7ee19bf52c 100644
--- a/pkgs/by-name/la/larksuite/package.nix
+++ b/pkgs/by-name/la/larksuite/package.nix
@@ -65,12 +65,12 @@
 let
   sources = {
     x86_64-linux = fetchurl {
-      url = "https://lf16-larkversion.larksuitecdn.com/obj/lark-version-sg/967dd7e4/Lark-linux_x64-7.59.12.deb";
-      hash = "sha256-Oa5tCn2l4zJzafzoxLfAZVXu0zWILKv+DeWJsQRsZtI=";
+      url = "https://lf16-larkversion.larksuitecdn.com/obj/lark-version-sg/daf759d9/Lark-linux_x64-7.62.9.deb";
+      hash = "sha256-1mYsj7MGJMM38VQkT33ZWcptcKiZ1fImhfg4sweFSBo=";
     };
     aarch64-linux = fetchurl {
-      url = "https://lf16-larkversion.larksuitecdn.com/obj/lark-version-sg/2d8485bc/Lark-linux_arm64-7.59.12.deb";
-      hash = "sha256-q27De0fseQEj3C9X77Z5s8FUSxXJ7gmPbFy10UaH3Sc=";
+      url = "https://lf16-larkversion.larksuitecdn.com/obj/lark-version-sg/7309853c/Lark-linux_arm64-7.62.9.deb";
+      hash = "sha256-vifLnio6CFQfPw+gdrp0HtrKVANskPB258GxAIfp+mQ=";
     };
   };
 
@@ -127,7 +127,7 @@ let
   ];
 
   pname = "larksuite";
-  version = "7.59.12";
+  version = "7.62.9";
 
 in
 stdenv.mkDerivation {

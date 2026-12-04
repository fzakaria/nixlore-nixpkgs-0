From: "Jack Rosenberg" <mail@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fosrl-newt: 1.20.1 -> 1.21.0
Date: Fri, 04 Dec 2026 10:28:08 +0000
Message-ID: <597451.patch.b3ae7ffcf471@nixpkgs.nixlore.dev>
In-Reply-To: <597451@nixpkgs.nixlore.dev>
References: <597451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597451/commits/b3ae7ffcf47181428529b340653334efea54be10
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fosrl-newt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/fosrl-newt/package.nix b/pkgs/by-name/fo/fosrl-newt/package.nix
index 14a6b16782d5..33ddd8291cb1 100644
--- a/pkgs/by-name/fo/fosrl-newt/package.nix
+++ b/pkgs/by-name/fo/fosrl-newt/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "newt";
-  version = "1.20.1";
+  version = "1.21.0";
 
   src = fetchFromGitHub {
     owner = "fosrl";
     repo = "newt";
     tag = finalAttrs.version;
-    hash = "sha256-S/ZQR0/1BFoqapk2kkzO9ahK09vSLT9C9YUblBnr08Y=";
+    hash = "sha256-yd0mx6X+G+9Oodhbz/o0eWL7IN6bLn0Y80aKNcLySNU=";
   };
 
-  vendorHash = "sha256-AYihZwCkuxRcHqMDnQJJEvbcSxPLLf3ws/vW+1qJBig=";
+  vendorHash = "sha256-2wQrNHplArbN+bSEiLbwbMdZNjVWBpOx9tZ8VnH8sBs=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 

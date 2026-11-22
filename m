From: "Jack Rosenberg" <mail@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fosrl-newt: 1.20.0 -> 1.20.1
Date: Sun, 22 Nov 2026 10:37:18 +0000
Message-ID: <591687.patch.eecd1bce3cb6@nixpkgs.nixlore.dev>
In-Reply-To: <591687@nixpkgs.nixlore.dev>
References: <591687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591687/commits/eecd1bce3cb6e549a3f9545b066261212b7a60cb
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fosrl-newt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/fosrl-newt/package.nix b/pkgs/by-name/fo/fosrl-newt/package.nix
index 81d588518899..14a6b16782d5 100644
--- a/pkgs/by-name/fo/fosrl-newt/package.nix
+++ b/pkgs/by-name/fo/fosrl-newt/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "newt";
-  version = "1.20.0";
+  version = "1.20.1";
 
   src = fetchFromGitHub {
     owner = "fosrl";
     repo = "newt";
     tag = finalAttrs.version;
-    hash = "sha256-K+pCgClmhrjZ2zx4+Yjp4Z+VFsZEg5uY6BcfAb3H300=";
+    hash = "sha256-S/ZQR0/1BFoqapk2kkzO9ahK09vSLT9C9YUblBnr08Y=";
   };
 
-  vendorHash = "sha256-g9OiXbL+mW5uDsOig4SIU90j8xsulf1zx+WSxKXuPbk=";
+  vendorHash = "sha256-AYihZwCkuxRcHqMDnQJJEvbcSxPLLf3ws/vW+1qJBig=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 

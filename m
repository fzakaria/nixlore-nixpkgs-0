From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fosrl-newt: 1.19.0 -> 1.20.0
Date: Wed, 04 Nov 2026 06:05:13 +0000
Message-ID: <583011.patch.7517f679c828@nixpkgs.nixlore.dev>
In-Reply-To: <583011@nixpkgs.nixlore.dev>
References: <583011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583011/commits/7517f679c82867153404a70f23a76b29a53ad288
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fosrl-newt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fo/fosrl-newt/package.nix b/pkgs/by-name/fo/fosrl-newt/package.nix
index 5d5b4d62a013..81d588518899 100644
--- a/pkgs/by-name/fo/fosrl-newt/package.nix
+++ b/pkgs/by-name/fo/fosrl-newt/package.nix
@@ -9,13 +9,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "newt";
-  version = "1.19.0";
+  version = "1.20.0";
 
   src = fetchFromGitHub {
     owner = "fosrl";
     repo = "newt";
     tag = finalAttrs.version;
-    hash = "sha256-V5VDETiBHBFno5WRHmnhMv/UQ/ewGrDU8/8l75qqL8E=";
+    hash = "sha256-K+pCgClmhrjZ2zx4+Yjp4Z+VFsZEg5uY6BcfAb3H300=";
   };
 
   vendorHash = "sha256-g9OiXbL+mW5uDsOig4SIU90j8xsulf1zx+WSxKXuPbk=";

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gopass-jsonapi: 1.17.4 -> 1.17.5
Date: Sun, 22 Nov 2026 22:46:54 +0000
Message-ID: <591890.patch.ab0393c42fe6@nixpkgs.nixlore.dev>
In-Reply-To: <591890@nixpkgs.nixlore.dev>
References: <591890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591890/commits/ab0393c42fe617f8feb8b07f5efc9a867817a529
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gopass-jsonapi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gopass-jsonapi/package.nix b/pkgs/by-name/go/gopass-jsonapi/package.nix
index e7ed9fef83b1..f1473da11c47 100644
--- a/pkgs/by-name/go/gopass-jsonapi/package.nix
+++ b/pkgs/by-name/go/gopass-jsonapi/package.nix
@@ -25,16 +25,16 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "gopass-jsonapi";
-  version = "1.17.4";
+  version = "1.17.5";
 
   src = fetchFromGitHub {
     owner = "gopasspw";
     repo = "gopass-jsonapi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LHC1cFq25/3qdOACve4rbBPIw3sxZzmKw/lytsHNpds=";
+    hash = "sha256-qJAN/gwjJjhOryfjyi99kuLMti2ydG8MleEm5/7TkPc=";
   };
 
-  vendorHash = "sha256-X+Z6QBoqFGi8uLDKefDDTqj/ACSfloFRkZEWDGLySJc=";
+  vendorHash = "sha256-YNB0NO4VyrJq7+ScizHozT+304Ec/W2THyxWmj9RoNs=";
 
   subPackages = [ "." ];
 

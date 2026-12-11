From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gopass: 1.17.5 -> 1.17.8
Date: Fri, 11 Dec 2026 00:35:37 +0000
Message-ID: <600570.patch.7be012870e1b@nixpkgs.nixlore.dev>
In-Reply-To: <600570@nixpkgs.nixlore.dev>
References: <600570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600570/commits/7be012870e1b676840901548b149301bcfadb5e2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gopass/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gopass/package.nix b/pkgs/by-name/go/gopass/package.nix
index 463c3738095c..61f14d396411 100644
--- a/pkgs/by-name/go/gopass/package.nix
+++ b/pkgs/by-name/go/gopass/package.nix
@@ -28,7 +28,7 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "gopass";
-  version = "1.17.5";
+  version = "1.17.8";
 
   nativeBuildInputs = [
     installShellFiles
@@ -39,10 +39,10 @@ buildGoModule (finalAttrs: {
     owner = "gopasspw";
     repo = "gopass";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Ocm2GctmIEyrz2lzW+Hza8WJz08LZPx7CJaZmAXqeLg=";
+    hash = "sha256-TLkfk6H+FsSO2bd9VfZmRfs2vgJ4D1f5C78p1rx7+lg=";
   };
 
-  vendorHash = "sha256-QjujMbJZ/48JZPwHIvbnmP7un0mY2jmiDD+CJGTRc4Q=";
+  vendorHash = "sha256-nkNICMrvwe01+G/limP4rzn9ic//gy7eHcjtorfT4nk=";
 
   subPackages = [ "." ];
 

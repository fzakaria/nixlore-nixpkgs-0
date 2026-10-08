From: "Otto Sabart" <seberm@seberm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lndinit: 0.1.22-beta -> 0.1.38-beta
Date: Thu, 08 Oct 2026 21:56:10 +0000
Message-ID: <571891.patch.783d6e6ba8a0@nixpkgs.nixlore.dev>
In-Reply-To: <571891@nixpkgs.nixlore.dev>
References: <571891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571891/commits/783d6e6ba8a03af814aab45592a328578ef13fa4
X-GitHub-Login: seberm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ln/lndinit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ln/lndinit/package.nix b/pkgs/by-name/ln/lndinit/package.nix
index 70ba0944074a..c2c322448a49 100644
--- a/pkgs/by-name/ln/lndinit/package.nix
+++ b/pkgs/by-name/ln/lndinit/package.nix
@@ -5,16 +5,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "lndinit";
-  version = "0.1.22-beta";
+  version = "0.1.38-beta";
 
   src = fetchFromGitHub {
     owner = "lightninglabs";
     repo = "lndinit";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-KXCObRUhXTEeb48hnQYrnb55g+nJomr52IIVpFDn+nY=";
+    hash = "sha256-O1sC6wFqfnC9sKsiNBurPI/vhJugmOJjG/7MLVrp0cQ=";
   };
 
-  vendorHash = "sha256-peyLhDEH9DKHAQfxVCvv92DErHjidA3DSjpN357Px6M=";
+  vendorHash = "sha256-Z/7PFoyTcZv6+T4fbNffXOPfeIP8f4+WEjFwDqMJutU";
 
   subPackages = [ "." ];
 

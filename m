From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brutespray: fix hash
Date: Thu, 19 Nov 2026 11:21:02 +0000
Message-ID: <590391.patch.69c393c9c6de@nixpkgs.nixlore.dev>
In-Reply-To: <590391@nixpkgs.nixlore.dev>
References: <590391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590391/commits/69c393c9c6de040c685fa32d0828991d78c323ff
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/brutespray/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/br/brutespray/package.nix b/pkgs/by-name/br/brutespray/package.nix
index e75c25eaa6f2..4b09140dbe06 100644
--- a/pkgs/by-name/br/brutespray/package.nix
+++ b/pkgs/by-name/br/brutespray/package.nix
@@ -14,7 +14,7 @@ buildGoModule (finalAttrs: {
     owner = "x90skysn3k";
     repo = "brutespray";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-USWN1PXRwTxI8D/3omca9xuCJMKgBgwpYlgrJHgsHgc=";
+    hash = "sha256-ZR/PxOp7lFby804E13k35W1WwDkb7zkGpeK61gOR+34=";
   };
 
   vendorHash = "sha256-nwece9Xd1qyzFx49d6OTp6H2ls/+eWVXBKcXnh8PI1o=";

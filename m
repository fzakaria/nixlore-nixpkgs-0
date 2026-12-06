From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] fulcio: 1.10.0 -> 1.10.2
Date: Sun, 06 Dec 2026 17:28:38 +0000
Message-ID: <598381.patch.1ad3ca0611a0@nixpkgs.nixlore.dev>
In-Reply-To: <598381@nixpkgs.nixlore.dev>
References: <598381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598381/commits/1ad3ca0611a0de47af5b348556a1e6df60899718
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fu/fulcio/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fu/fulcio/package.nix b/pkgs/by-name/fu/fulcio/package.nix
index 220e0bca1fef..c50066a9950c 100644
--- a/pkgs/by-name/fu/fulcio/package.nix
+++ b/pkgs/by-name/fu/fulcio/package.nix
@@ -15,13 +15,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "fulcio";
-  version = "1.10.0";
+  version = "1.10.2";
 
   src = fetchFromGitHub {
     owner = "sigstore";
     repo = "fulcio";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CMcc22fejIKvb7Urlb0Z/YSxFy9SG0PAxn6X+jDPNMo=";
+    hash = "sha256-r+TwcpM0LxUrrPC9tLi3vKYbTx98si1kdHLe0qqz24w=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
@@ -33,7 +33,7 @@ buildGoModule (finalAttrs: {
       find "$out" -name .git -print0 | xargs -0 rm -rf
     '';
   };
-  vendorHash = "sha256-iBDVv8/krQOC1WRBXNB0U5tS4CrIdhr31bcdWoRYjno=";
+  vendorHash = "sha256-sOATArP05dUuuKGLZv21TRahTuzYBLJhD82huOw0Fso=";
 
   nativeBuildInputs = [ installShellFiles ];
 

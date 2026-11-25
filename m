From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.m2: 1.26.6 -> 1.26.11
Date: Wed, 25 Nov 2026 21:36:29 +0000
Message-ID: <593305.patch.4851275cd9ea@nixpkgs.nixlore.dev>
In-Reply-To: <593305@nixpkgs.nixlore.dev>
References: <593305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593305/commits/4851275cd9ea9fedd5ff6dcdf15015569154dfc5
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/elisp-packages/manual-packages/m2/package.nix     | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/m2/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/m2/package.nix
index cad83545d098..aa8a07c01abd 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/m2/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/m2/package.nix
@@ -8,13 +8,13 @@ melpaBuild {
   pname = "m2";
   ename = "M2";
 
-  version = "1.26.6";
+  version = "1.26.11";
 
   src = fetchFromGitHub {
     owner = "Macaulay2";
     repo = "M2-emacs";
-    rev = "ae882ab04da19f62c62462ef9604251a0b30a9f5";
-    hash = "sha256-8qnPzLR616Oypb6YGUm1cVj8jd1QDdeajHkVaTaEnX4=";
+    rev = "aeac7105993337648eae572d2f8fbec3d4aeeaca";
+    hash = "sha256-qPBwcFfJ3JemhEKUdB7cmbvaQvx8CaFx37Z36aMnFHg=";
   };
 
   postPatch = ''

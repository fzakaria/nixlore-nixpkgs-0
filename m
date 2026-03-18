From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-fonts: 0-unstable-2024-06-21 -> 0-unstable-2026-03-13
Date: Wed, 18 Mar 2026 19:48:08 +0000
Message-ID: <501123.patch.3ed45698e56d@nixpkgs.nixlore.dev>
In-Reply-To: <501123@nixpkgs.nixlore.dev>
References: <501123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501123/commits/3ed45698e56d858ed38ccb4c3ac56f1f08bda914
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/google-fonts/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/google-fonts/package.nix b/pkgs/by-name/go/google-fonts/package.nix
index b5c10f794636..4e43b4313c61 100644
--- a/pkgs/by-name/go/google-fonts/package.nix
+++ b/pkgs/by-name/go/google-fonts/package.nix
@@ -7,7 +7,7 @@
 
 stdenvNoCC.mkDerivation {
   pname = "google-fonts";
-  version = "unstable-2024-06-21";
+  version = "0-unstable-2026-03-13";
 
   # Adobe Blank is split out in a separate output,
   # because it causes crashes with `libfontconfig`.
@@ -20,8 +20,8 @@ stdenvNoCC.mkDerivation {
   src = fetchFromGitHub {
     owner = "google";
     repo = "fonts";
-    rev = "d5ea3092960d3d5db0b7a9890c828bafbf159c51";
-    hash = "sha256-jQVwAgrZzdCVD4aaX4vYJLqj67t9vn60bYPuBWWMbBg=";
+    rev = "5174b3333331c966c38f4355d50b03ca1c1df2f9";
+    hash = "sha256-XvFlnyXCM69WscpY20EhKAaKYj1fs0eqmODZWx0NIPg=";
   };
 
   postPatch = ''

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] code-server: 4.140.0 -> 4.143.1
Date: Mon, 26 Oct 2026 10:27:17 +0000
Message-ID: <579167.patch.9ca726502a47@nixpkgs.nixlore.dev>
In-Reply-To: <579167@nixpkgs.nixlore.dev>
References: <579167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579167/commits/9ca726502a47901ddf1ab3109043578090efb6ad
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/code-server/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/code-server/package.nix b/pkgs/by-name/co/code-server/package.nix
index 6ffd38e1532f..251f814a94b7 100644
--- a/pkgs/by-name/co/code-server/package.nix
+++ b/pkgs/by-name/co/code-server/package.nix
@@ -80,8 +80,8 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "code-server";
-  version = "4.140.0";
-  npmDepsHash = "sha256-ttccUM1xjUvnc5Y6ERtQzKNzWt8+7Kf3rPrFhjObGAo=";
+  version = "4.143.1";
+  npmDepsHash = "sha256-9Fz5HH5m+EdW7bnrsF1ttyXZKb6tS7FyEnbBcgBK+Z0=";
 
   src = fetchFromGitHub {
     owner = "coder";
@@ -91,7 +91,7 @@ stdenv.mkDerivation (finalAttrs: {
     postCheckout = ''
       git -C "$out" rev-parse HEAD > "$out/.git-revision"
     '';
-    hash = "sha256-M/Sxl08PiiTiqhfxk510FSktSp0a/j74zPzycWcV+xE=";
+    hash = "sha256-WOv0fZkpvonn80oAHDx2iWb+MrhKP5BO0vCh0QKXmYw=";
   };
 
   npmDeps =

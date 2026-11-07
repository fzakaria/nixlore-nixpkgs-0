From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] code-server: 4.143.1 -> 4.145.2
Date: Sat, 07 Nov 2026 03:03:58 +0000
Message-ID: <584254.patch.685c30b07d7d@nixpkgs.nixlore.dev>
In-Reply-To: <584254@nixpkgs.nixlore.dev>
References: <584254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584254/commits/685c30b07d7d362159820934fc6f4ba06a3b5090
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/code-server/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/code-server/package.nix b/pkgs/by-name/co/code-server/package.nix
index 251f814a94b7..6fc1b50180da 100644
--- a/pkgs/by-name/co/code-server/package.nix
+++ b/pkgs/by-name/co/code-server/package.nix
@@ -80,8 +80,8 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "code-server";
-  version = "4.143.1";
-  npmDepsHash = "sha256-9Fz5HH5m+EdW7bnrsF1ttyXZKb6tS7FyEnbBcgBK+Z0=";
+  version = "4.145.2";
+  npmDepsHash = "sha256-45vnSyVIgTvDk6WHYSwwGZ2wzVN1RLHEF9NSwp90K/o=";
 
   src = fetchFromGitHub {
     owner = "coder";
@@ -91,7 +91,7 @@ stdenv.mkDerivation (finalAttrs: {
     postCheckout = ''
       git -C "$out" rev-parse HEAD > "$out/.git-revision"
     '';
-    hash = "sha256-WOv0fZkpvonn80oAHDx2iWb+MrhKP5BO0vCh0QKXmYw=";
+    hash = "sha256-5CxXmgOvEUfdIW3rFlo3Zx7iCPIUfJja8X1O7LOUnk8=";
   };
 
   npmDeps =

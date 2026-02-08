From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bolt-launcher: fetchFromGitea -> fetchFromCodeberg
Date: Sun, 08 Feb 2026 10:05:25 +0000
Message-ID: <488268.patch.f0e373f27f33@nixpkgs.nixlore.dev>
In-Reply-To: <488268@nixpkgs.nixlore.dev>
References: <488268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488268/commits/f0e373f27f33b2f83de1d6f8a76ff404e491af9d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package was merged after the fetchFromCodeberg treewide.

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
(cherry picked from commit 1cd5edf6eb8f7591153335a99c72b8174cc5f52b)
---
 pkgs/by-name/bo/bolt-launcher/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bo/bolt-launcher/package.nix b/pkgs/by-name/bo/bolt-launcher/package.nix
index 3f6122c0db9d..594af3318c11 100644
--- a/pkgs/by-name/bo/bolt-launcher/package.nix
+++ b/pkgs/by-name/bo/bolt-launcher/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
   makeWrapper,
   cmake,
   ninja,
@@ -39,8 +39,7 @@ let
     pname = "bolt-launcher";
     version = "0.21.0";
 
-    src = fetchFromGitea {
-      domain = "codeberg.org";
+    src = fetchFromCodeberg {
       owner = "AdamCake";
       repo = "Bolt";
       tag = finalAttrs.version;

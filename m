From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bolt-launcher: fetchFromGitea -> fetchFromCodeberg
Date: Sun, 08 Feb 2026 02:03:02 +0000
Message-ID: <488173.patch.1cd5edf6eb8f@nixpkgs.nixlore.dev>
In-Reply-To: <488173@nixpkgs.nixlore.dev>
References: <488173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488173/commits/1cd5edf6eb8f7591153335a99c72b8174cc5f52b
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package was merged after the fetchFromCodeberg treewide.

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/bo/bolt-launcher/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bo/bolt-launcher/package.nix b/pkgs/by-name/bo/bolt-launcher/package.nix
index f23f36a303ee..8c063c22c932 100644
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
@@ -44,8 +44,7 @@ let
     pname = "bolt-launcher";
     version = "0.21.1";
 
-    src = fetchFromGitea {
-      domain = "codeberg.org";
+    src = fetchFromCodeberg {
       owner = "AdamCake";
       repo = "Bolt";
       tag = finalAttrs.version;

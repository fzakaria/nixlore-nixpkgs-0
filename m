From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dokieli: fix license
Date: Wed, 12 Aug 2026 16:09:13 +0000
Message-ID: <551931.patch.33f0f7767318@nixpkgs.nixlore.dev>
In-Reply-To: <551931@nixpkgs.nixlore.dev>
References: <551931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551931/commits/33f0f77673183a83a9ea0857a20904d6cec0b930
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Source is Apache-2.0; media is CC BY 4.0. MIT was never used.

Assisted-by: Grok (xAI, grok-4.5)
(cherry picked from commit 6e76e11deec272792042bcebddb63ce72724502f)
---
 pkgs/by-name/do/dokieli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/do/dokieli/package.nix b/pkgs/by-name/do/dokieli/package.nix
index a5cafe45c0f9..6cb45e4d6366 100644
--- a/pkgs/by-name/do/dokieli/package.nix
+++ b/pkgs/by-name/do/dokieli/package.nix
@@ -79,9 +79,9 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Clientside editor for decentralised article publishing, annotations and social interactions";
     homepage = "https://github.com/dokieli/dokieli";
-    license = with lib.licenses; [
-      cc-by-40
-      mit
+    license = lib.licenses.AND [
+      lib.licenses.asl20
+      lib.licenses.cc-by-40
     ];
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ shogo ];

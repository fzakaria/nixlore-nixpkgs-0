From: "Leonardo Neves" <leonardo.neves@rnl.tecnico.ulisboa.pt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] icu78: 78.1 -> 78.2
Date: Mon, 06 Apr 2026 16:01:13 +0000
Message-ID: <507306.patch.b5769cf48025@nixpkgs.nixlore.dev>
In-Reply-To: <507306@nixpkgs.nixlore.dev>
References: <507306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507306/commits/b5769cf48025ecf52707ead374625f4aa998b696
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f6c757afc6315cf5e3ebaa82b531e1693b1f0f8b)
---
 pkgs/development/libraries/icu/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/icu/default.nix b/pkgs/development/libraries/icu/default.nix
index ec5447a751b4..a330d11e7855 100644
--- a/pkgs/development/libraries/icu/default.nix
+++ b/pkgs/development/libraries/icu/default.nix
@@ -24,8 +24,8 @@ let
 in
 {
   icu78 = make-icu {
-    version = "78.1";
-    hash = "sha256-Yhf1jKObIxJ2Bc/Gx+DTR1/ksNYxVwETg9cWy0FheIY=";
+    version = "78.2";
+    hash = "sha256-Pploe1xDXUsgljDi0uu3mQbJhGheeGNQeLZy4DyJ3zU=";
   };
   icu77 = make-icu {
     version = "77.1";

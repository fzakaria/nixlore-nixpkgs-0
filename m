From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qownnotes: 26.11.5 -> 26.11.11
Date: Wed, 18 Nov 2026 15:35:23 +0000
Message-ID: <589963.patch.c946230c5c1f@nixpkgs.nixlore.dev>
In-Reply-To: <589963@nixpkgs.nixlore.dev>
References: <589963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589963/commits/c946230c5c1fb7b6d4242f9cef33a8e65506f1ac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qo/qownnotes/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qo/qownnotes/package.nix b/pkgs/by-name/qo/qownnotes/package.nix
index f2af018956ad..003e91064734 100644
--- a/pkgs/by-name/qo/qownnotes/package.nix
+++ b/pkgs/by-name/qo/qownnotes/package.nix
@@ -19,11 +19,11 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "qownnotes";
   appname = "QOwnNotes";
-  version = "26.11.5";
+  version = "26.11.11";
 
   src = fetchurl {
     url = "https://github.com/pbek/QOwnNotes/releases/download/v${finalAttrs.version}/qownnotes-${finalAttrs.version}.tar.xz";
-    hash = "sha256-O3MRk1bUfQcRGSjB9BjR7GdtQdE01x949XkWRjcFNno=";
+    hash = "sha256-e9awWWy5hMsSvNVjTXKQzblFe6lPQoF9hQzCEr3wsWg=";
   };
 
   nativeBuildInputs = [

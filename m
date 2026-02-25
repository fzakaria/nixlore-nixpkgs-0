From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-php-only: 0.24.2-unstable-2025-11-24 -> 0.24.2-unstable-2026-03-19
Date: Wed, 25 Feb 2026 09:56:57 +0000
Message-ID: <493966.patch.d4d8d95dcd72@nixpkgs.nixlore.dev>
In-Reply-To: <493966@nixpkgs.nixlore.dev>
References: <493966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493966/commits/d4d8d95dcd721948e34900bef6e3c045cef8a812
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/parsing/tree-sitter/grammars/grammar-sources.nix  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
index 8d1e6f580439..fbdcc9a8fb16 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
@@ -1910,10 +1910,10 @@
   };
 
   php-only = {
-    version = "0.24.2-unstable-2025-11-24";
+    version = "0.24.2-unstable-2026-03-19";
     url = "github:tree-sitter/tree-sitter-php";
-    rev = "7d07b41ce2d442ca9a90ed85d0075eccc17ae315";
-    hash = "sha256-XEKlsqC7HJ3mShmcwmfpezNP9DHE8f73f7/ru4MuxEo=";
+    rev = "3f2465c217d0a966d41e584b42d75522f2a3149e";
+    hash = "sha256-RV6wHYVTOFdRYMqXdPw2Ryk3FadJJ4jcJVFjsJG8Ri0=";
     meta = {
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [

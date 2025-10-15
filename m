From: "Andrea Ciceri" <andrea.ciceri@autistici.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] tree-sitter: remove unused argument
Date: Wed, 15 Oct 2025 14:32:29 +0000
Message-ID: <452275.patch.90abe7beda13@nixpkgs.nixlore.dev>
In-Reply-To: <452275@nixpkgs.nixlore.dev>
References: <452275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452275/commits/90abe7beda133b81a0e8386cdacba6d8c0008e72
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/parsing/tree-sitter/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
index 55b712640b80..330787c8efac 100644
--- a/pkgs/development/tools/parsing/tree-sitter/default.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/default.nix
@@ -5,7 +5,6 @@
   fetchFromGitLab,
   fetchFromSourcehut,
   nix-update-script,
-  runCommand,
   which,
   rustPlatform,
   emscripten,

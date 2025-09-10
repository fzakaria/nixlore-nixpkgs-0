From: "Amaan Qureshi" <contact@amaanq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tree-sitter: add amaanq as maintainer
Date: Wed, 10 Sep 2025 20:26:50 +0000
Message-ID: <441877.patch.a920ea986291@nixpkgs.nixlore.dev>
In-Reply-To: <441877@nixpkgs.nixlore.dev>
References: <441877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441877/commits/a920ea9862916ab99d7beddd385f95b1f4db3e23
X-GitHub-Login: amaanq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/parsing/tree-sitter/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
index 499942477a8e..542d0ac8be25 100644
--- a/pkgs/development/tools/parsing/tree-sitter/default.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/default.nix
@@ -270,6 +270,7 @@ rustPlatform.buildRustPackage {
     maintainers = with lib.maintainers; [
       Profpatsch
       uncenter
+      amaanq
     ];
   };
 }

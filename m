From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] ghidra-extensions.ret-sync: fix version date
Date: Fri, 07 Aug 2026 01:26:31 +0000
Message-ID: <550063.patch.14b3a8da0501@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/14b3a8da0501d7328ce58b1872db2ae94e29bf33
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/bootleg/ret-sync/commit/0617c75746ddde7fe2bdbbf880175af8ad27553e was made at 2023-09-14
---
 pkgs/tools/security/ghidra/extensions/ret-sync/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/ghidra/extensions/ret-sync/default.nix b/pkgs/tools/security/ghidra/extensions/ret-sync/default.nix
index 57bc754257c5..84dc6e509048 100644
--- a/pkgs/tools/security/ghidra/extensions/ret-sync/default.nix
+++ b/pkgs/tools/security/ghidra/extensions/ret-sync/default.nix
@@ -7,7 +7,7 @@
 }:
 buildGhidraExtension {
   pname = "ret-sync-ghidra";
-  version = "0-unstable-2024-05-29";
+  version = "0-unstable-2023-09-14";
 
   src = fetchFromGitHub {
     owner = "bootleg";

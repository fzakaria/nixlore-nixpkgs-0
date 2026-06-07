From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-sshclientconfig: 2026.4.23 -> 2026.6.4
Date: Sun, 07 Jun 2026 23:47:56 +0000
Message-ID: <529328.patch.e5d0f2ac3010@nixpkgs.nixlore.dev>
In-Reply-To: <529328@nixpkgs.nixlore.dev>
References: <529328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529328/commits/e5d0f2ac3010cb7b3586f4e6079f5129530437b6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 7d56da69a556..2927e2aa40e8 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -2516,9 +2516,9 @@
   };
 
   sshclientconfig = rec {
-    version = "2026.4.23";
+    version = "2026.6.4";
     url = "github:metio/tree-sitter-ssh-client-config?ref=${version}";
-    hash = "sha256-2tAoK0X52cA+BkBus3aW3rlu+q3himH0WpgmU07aCcM=";
+    hash = "sha256-jluMtWRFuyG8WGiVn1ge2NfSdRIq8zqS1R12AG/Imtc=";
     meta = {
       license = lib.licenses.cc0;
       maintainers = with lib.maintainers; [

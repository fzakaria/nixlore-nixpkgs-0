From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-sshclientconfig: 2026.3.19 -> 2026.4.9
Date: Thu, 09 Apr 2026 10:18:58 +0000
Message-ID: <508276.patch.4aa12738ba49@nixpkgs.nixlore.dev>
In-Reply-To: <508276@nixpkgs.nixlore.dev>
References: <508276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508276/commits/4aa12738ba49b95c42d7df4bdc56014da0a89776
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/parsing/tree-sitter/grammars/grammar-sources.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
index bf672fccf608..f6ec3302a181 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
@@ -2484,9 +2484,9 @@
   };
 
   sshclientconfig = rec {
-    version = "2026.3.19";
+    version = "2026.4.9";
     url = "github:metio/tree-sitter-ssh-client-config?ref=${version}";
-    hash = "sha256-lR9YMp62YjB4OF/eSQlbEDOqGu5Ag/YMrZBIHldXN6s=";
+    hash = "sha256-6DyyfBbq72J6ciCCLRn2oN30/+VY55ztshoOinZpbHE=";
     meta = {
       license = lib.licenses.cc0;
       maintainers = with lib.maintainers; [

From: "Anthony Wang" <a@unnamed.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rocqPackages.parsec: support Rocq 9.2
Date: Sun, 13 Sep 2026 19:58:10 +0000
Message-ID: <562998.patch.c8dea539929d@nixpkgs.nixlore.dev>
In-Reply-To: <562998@nixpkgs.nixlore.dev>
References: <562998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562998/commits/c8dea539929d6e2f29e1cdafde2928bbd51bff6b
X-GitHub-Login: i-love-lean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocq-modules/parsec/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/rocq-modules/parsec/default.nix b/pkgs/development/rocq-modules/parsec/default.nix
index ff838ade89dd..16ddfec15bea 100644
--- a/pkgs/development/rocq-modules/parsec/default.nix
+++ b/pkgs/development/rocq-modules/parsec/default.nix
@@ -26,7 +26,7 @@ mkCoqDerivation {
     in
     with lib.versions;
     lib.switch coq.version [
-      (case (range "8.14" "9.1") "0.2.0")
+      (case (range "8.14" "9.2") "0.2.0")
       (case (range "8.14" "8.20") "0.1.2")
       (case (range "8.12" "8.16") "0.1.1")
       (case (range "8.12" "8.13") "0.1.0")

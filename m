From: "Anthony Wang" <a@unnamed.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rocqPackages.json: support Rocq 9.2
Date: Sun, 13 Sep 2026 19:58:11 +0000
Message-ID: <562998.patch.642584d6c809@nixpkgs.nixlore.dev>
In-Reply-To: <562998@nixpkgs.nixlore.dev>
References: <562998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562998/commits/642584d6c8093712857818148b1fdf3b9aad749e
X-GitHub-Login: i-love-lean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocq-modules/json/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/rocq-modules/json/default.nix b/pkgs/development/rocq-modules/json/default.nix
index 5cf1c73c8a11..8538425d818c 100644
--- a/pkgs/development/rocq-modules/json/default.nix
+++ b/pkgs/development/rocq-modules/json/default.nix
@@ -19,7 +19,7 @@
       inherit (lib.versions) range;
     in
     lib.switch coq.coq-version [
-      (case (range "8.14" "9.1") "0.2.0")
+      (case (range "8.14" "9.2") "0.2.0")
       (case (range "8.14" "8.20") "0.1.3")
     ] null;
   release = {

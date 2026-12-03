From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] rocqPackages.deriving: enable for rocq 9.3
Date: Thu, 03 Dec 2026 08:04:42 +0000
Message-ID: <596954.patch.6681e0f85896@nixpkgs.nixlore.dev>
In-Reply-To: <596954@nixpkgs.nixlore.dev>
References: <596954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596954/commits/6681e0f858967ded1b9aebdfce1a99e6f92f3c21
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2d51358dd8e695ef1dbde022f8088a01d9208a98)
---
 pkgs/development/rocq-modules/deriving/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/rocq-modules/deriving/default.nix b/pkgs/development/rocq-modules/deriving/default.nix
index fa5a2b60718d..987720194282 100644
--- a/pkgs/development/rocq-modules/deriving/default.nix
+++ b/pkgs/development/rocq-modules/deriving/default.nix
@@ -26,7 +26,7 @@ mkCoqDerivation {
     lib.switch
       [ coq.coq-version ssreflect.version ]
       [
-        (case (range "8.17" "9.2") (range "2.0.0" "2.6.0") "0.2.3")
+        (case (range "8.17" "9.3") (range "2.0.0" "2.6.0") "0.2.3")
         (case (range "8.11" "8.20") (isLe "2.0.0") "0.1.1")
       ]
       null;

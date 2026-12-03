From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] rocqPackages.extructures: enable for rocq 9.3
Date: Thu, 03 Dec 2026 08:04:43 +0000
Message-ID: <596954.patch.3272dee2758a@nixpkgs.nixlore.dev>
In-Reply-To: <596954@nixpkgs.nixlore.dev>
References: <596954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596954/commits/3272dee2758ac9ad330f2de71e11a8d599ed0772
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e34a5094acb1bc2c698247ff6adb7a9603894ba6)
---
 pkgs/development/rocq-modules/extructures/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/rocq-modules/extructures/default.nix b/pkgs/development/rocq-modules/extructures/default.nix
index 2870d6dd68e2..4fd9b3ca9653 100644
--- a/pkgs/development/rocq-modules/extructures/default.nix
+++ b/pkgs/development/rocq-modules/extructures/default.nix
@@ -26,7 +26,7 @@
     lib.switch
       [ coq.coq-version mathcomp-boot.version ]
       [
-        (case (range "9.0" "9.2") (range "2.5.0" "2.6.0") "0.6.0")
+        (case (range "9.0" "9.3") (range "2.5.0" "2.6.0") "0.6.0")
         (case (range "8.17" "9.1") (range "2.0.0" "2.5.0") "0.5.0")
         (case (range "8.17" "8.20") (range "2.0.0" "2.3.0") "0.4.0")
         (case (range "8.11" "8.20") (range "1.12.0" "1.19.0") "0.3.1")

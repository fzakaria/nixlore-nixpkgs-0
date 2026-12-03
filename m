From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] rocqPackages.corn: enable for rocq 9.3
Date: Thu, 03 Dec 2026 08:04:41 +0000
Message-ID: <596954.patch.ad13536568c1@nixpkgs.nixlore.dev>
In-Reply-To: <596954@nixpkgs.nixlore.dev>
References: <596954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596954/commits/ad13536568c14dfc4dabd15b46131fb37eae1495
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b91492fd44d178bd544da49ea354c4062adb3cac)
---
 pkgs/development/rocq-modules/corn/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/rocq-modules/corn/default.nix b/pkgs/development/rocq-modules/corn/default.nix
index b93d9d2f47b1..c4482af8c3af 100644
--- a/pkgs/development/rocq-modules/corn/default.nix
+++ b/pkgs/development/rocq-modules/corn/default.nix
@@ -17,7 +17,7 @@
     in
     with lib.versions;
     lib.switch coq.coq-version [
-      (case (range "8.19" "9.2") "9.2.0")
+      (case (range "8.19" "9.3") "9.2.0")
       (case (range "8.18" "9.0") "9.0.0")
       (case (range "8.18" "8.20") "8.20.0")
       (case (range "8.17" "8.20") "8.19.0")

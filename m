From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocqPackages.equations: 1.3.2+9.2 -> 1.3.2+9.3
Date: Fri, 11 Sep 2026 07:32:35 +0000
Message-ID: <562191.patch.74c2f8cdd77e@nixpkgs.nixlore.dev>
In-Reply-To: <562191@nixpkgs.nixlore.dev>
References: <562191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562191/commits/74c2f8cdd77e41ca74100b4d380c83e5020cd298
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocq-modules/equations/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/rocq-modules/equations/default.nix b/pkgs/development/rocq-modules/equations/default.nix
index 4f82713e169b..81eb113a9e3c 100644
--- a/pkgs/development/rocq-modules/equations/default.nix
+++ b/pkgs/development/rocq-modules/equations/default.nix
@@ -17,6 +17,7 @@
       case = case: out: { inherit case out; };
     in
     lib.switch coq.coq-version [
+      (case "9.3" "1.3.2+9.3")
       (case "9.2" "1.3.2+9.2")
       (case "9.1" "1.3.1+9.1")
       (case "9.0" "1.3.1+9.0")
@@ -86,6 +87,8 @@
   release."1.3.1+9.1".hash = "sha256-LtYbAR3jt+JbYcqP+m1n3AZhAWSMIeOZtmdSJwg7L1A=";
   release."1.3.2+9.2".rev = "v1.3.2-9.2";
   release."1.3.2+9.2".hash = "sha256-wpl6Uxy3M2xYuBZPLdsvkvBfXqzplHRrNjyePgLi2X4=";
+  release."1.3.2+9.3".rev = "v1.3.2-9.3";
+  release."1.3.2+9.3".hash = "sha256-V7uHxLkd5rqmu5IqI7KPAGU9rtH2fbroYvwcDuOm3vw=";
 
   mlPlugin = true;
 

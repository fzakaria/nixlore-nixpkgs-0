From: "4ever2" <3417013+4ever2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coqPackages.equations: 1.3.1 -> 1.3.2
Date: Thu, 28 May 2026 10:16:01 +0000
Message-ID: <525160.patch.dd689bfc16a8@nixpkgs.nixlore.dev>
In-Reply-To: <525160@nixpkgs.nixlore.dev>
References: <525160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525160/commits/dd689bfc16a866530bb370629558d958214a0011
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 811493b89b305a00673392f7e871efebc074e733)
---
 pkgs/development/coq-modules/equations/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/coq-modules/equations/default.nix b/pkgs/development/coq-modules/equations/default.nix
index 1db330b2d7b5..ba1a136a6404 100644
--- a/pkgs/development/coq-modules/equations/default.nix
+++ b/pkgs/development/coq-modules/equations/default.nix
@@ -17,6 +17,7 @@
       case = case: out: { inherit case out; };
     in
     lib.switch coq.coq-version [
+      (case "9.2" "1.3.2+9.2")
       (case "9.1" "1.3.1+9.1")
       (case "9.0" "1.3.1+9.0")
       (case "8.20" "1.3.1+8.20")
@@ -83,6 +84,8 @@
   release."1.3.1+9.0".sha256 = "sha256-186Z0/wCuGAjIvG1LoYBMPooaC6HmnKWowYXuR0y6bA=";
   release."1.3.1+9.1".rev = "v1.3.1-9.1";
   release."1.3.1+9.1".sha256 = "sha256-LtYbAR3jt+JbYcqP+m1n3AZhAWSMIeOZtmdSJwg7L1A=";
+  release."1.3.2+9.2".rev = "v1.3.2-9.2";
+  release."1.3.2+9.2".sha256 = "sha256-wpl6Uxy3M2xYuBZPLdsvkvBfXqzplHRrNjyePgLi2X4=";
 
   mlPlugin = true;
 

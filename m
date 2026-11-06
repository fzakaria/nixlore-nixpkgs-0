From: "Wolfgang Meier" <womeier@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rocqPackages.metarocq: release version 1.5.1-9.2
Date: Fri, 06 Nov 2026 12:55:14 +0000
Message-ID: <584002.patch.a7a0e12b1ad5@nixpkgs.nixlore.dev>
In-Reply-To: <584002@nixpkgs.nixlore.dev>
References: <584002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584002/commits/a7a0e12b1ad51a3de8a8a0333178daeaea5813b0
X-GitHub-Login: womeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocq-modules/metarocq/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/rocq-modules/metarocq/default.nix b/pkgs/development/rocq-modules/metarocq/default.nix
index 41fa889901e8..b2abd451eadb 100644
--- a/pkgs/development/rocq-modules/metarocq/default.nix
+++ b/pkgs/development/rocq-modules/metarocq/default.nix
@@ -17,6 +17,7 @@ let
       case = case: out: { inherit case out; };
     in
     lib.switch coq.coq-version [
+      (case "9.2" "1.5.1-9.2")
       (case "9.1" "1.5.1-9.1")
       (case "9.0" "1.4-9.0.1")
     ] null;
@@ -26,6 +27,7 @@ let
     "1.4-9.1".hash = "sha256-v6jFvUavIzyb/e6ytAaZjxQLFM9uW9TDUB77yRO74eE=";
     "1.4.1-9.1".hash = "sha256-tzoAWX74lg7pArGVP11QBvDRKMvmGxXvrf3+1E3Y4DI=";
     "1.5.1-9.1".hash = "sha256-0iFnSzfbufn2XhJ8EPyWu3KIiHYwxfMVQa2KT6GSR7s=";
+    "1.5.1-9.2".hash = "sha256-sinpbes0dEg2dGueu90ckY+qoyzeUS0uG6RrozHN86E=";
   };
   releaseRev = v: "v${v}";
 

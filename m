From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/29] maintainers: drop diegolelis
Date: Tue, 25 Nov 2025 18:48:23 +0000
Message-ID: <465018.patch.a19c83855a32@nixpkgs.nixlore.dev>
In-Reply-To: <465018@nixpkgs.nixlore.dev>
References: <465018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465018/commits/a19c83855a3208de02f09faa5620ed397d1db6a2
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive since 2024.
---
 maintainers/maintainer-list.nix                       | 6 ------
 pkgs/applications/networking/cluster/kops/default.nix | 1 -
 pkgs/by-name/ku/kuttl/package.nix                     | 1 -
 3 files changed, 8 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ddd89802b6f9..769d4c751753 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6541,12 +6541,6 @@
     githubId = 41772157;
     name = "Dict Xiong";
   };
-  diegolelis = {
-    email = "diego.o.lelis@gmail.com";
-    github = "DiegoLelis";
-    githubId = 8404455;
-    name = "Diego Lelis";
-  };
   diegs = {
     email = "dpontor@gmail.com";
     github = "diegs";
diff --git a/pkgs/applications/networking/cluster/kops/default.nix b/pkgs/applications/networking/cluster/kops/default.nix
index 927e6ac75a6a..41158b2ee4eb 100644
--- a/pkgs/applications/networking/cluster/kops/default.nix
+++ b/pkgs/applications/networking/cluster/kops/default.nix
@@ -62,7 +62,6 @@ let
         maintainers = with maintainers; [
           offline
           zimbatm
-          diegolelis
           yurrriq
         ];
       };
diff --git a/pkgs/by-name/ku/kuttl/package.nix b/pkgs/by-name/ku/kuttl/package.nix
index a2c44232cc1b..7c2e2033a29a 100644
--- a/pkgs/by-name/ku/kuttl/package.nix
+++ b/pkgs/by-name/ku/kuttl/package.nix
@@ -30,7 +30,6 @@ buildGoModule rec {
     description = "KUbernetes Test TooL (KUTTL) provides a declarative approach to testing production-grade Kubernetes operators";
     homepage = "https://github.com/kudobuilder/kuttl";
     license = licenses.asl20;
-    maintainers = with maintainers; [ diegolelis ];
     mainProgram = "kubectl-kuttl";
   };
 }

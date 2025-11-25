From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/29] maintainers: drop zbioe
Date: Tue, 25 Nov 2025 18:48:11 +0000
Message-ID: <465018.patch.2924dfcfff4d@nixpkgs.nixlore.dev>
In-Reply-To: <465018@nixpkgs.nixlore.dev>
References: <465018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465018/commits/2924dfcfff4dc225422d0b590d1bac881f172846
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive since 2021.
---
 maintainers/maintainer-list.nix                       | 6 ------
 pkgs/applications/networking/cluster/kuma/default.nix | 1 -
 2 files changed, 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 952456035801..717c7b974a1c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -29213,12 +29213,6 @@
     github = "zazedd";
     githubId = 93401987;
   };
-  zbioe = {
-    name = "Iury Fukuda";
-    email = "zbioe@protonmail.com";
-    github = "zbioe";
-    githubId = 7332055;
-  };
   zebradil = {
     email = "german.lashevich+nixpkgs@gmail.com";
     github = "zebradil";
diff --git a/pkgs/applications/networking/cluster/kuma/default.nix b/pkgs/applications/networking/cluster/kuma/default.nix
index 490b926c7e27..7d612b59ef2b 100644
--- a/pkgs/applications/networking/cluster/kuma/default.nix
+++ b/pkgs/applications/networking/cluster/kuma/default.nix
@@ -71,6 +71,5 @@ buildGoModule rec {
     homepage = "https://kuma.io/";
     changelog = "https://github.com/kumahq/kuma/blob/${version}/CHANGELOG.md";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ zbioe ];
   };
 }

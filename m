From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: remove carpinchomug
Date: Mon, 11 Aug 2025 14:18:17 +0000
Message-ID: <432818.patch.05fa080d0055@nixpkgs.nixlore.dev>
In-Reply-To: <432818@nixpkgs.nixlore.dev>
References: <432818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432818/commits/05fa080d0055d1ad15e581a912d7cb1c69ca7ac1
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No longer has a GitHub account.

Has not committed since initially adding themselves as a maintainer,
which was done as part of adding libctl:

2022-03-17 b792b179ae7e5e75d8396db51a3a2df989b444df
2022-03-17 9cdf795143a2ca42e32f42801e09f5f738660fed

libctl therefore has no listed maintainers.
---
 maintainers/maintainer-list.nix    | 6 ------
 pkgs/by-name/li/libctl/package.nix | 2 +-
 2 files changed, 1 insertion(+), 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ad57c90e9df5..5544887f1106 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4186,12 +4186,6 @@
     github = "carlthome";
     githubId = 1595907;
   };
-  carpinchomug = {
-    email = "aki.suda@protonmail.com";
-    github = "carpinchomug";
-    githubId = 101536256;
-    name = "Akiyoshi Suda";
-  };
   cartr = {
     email = "carter.sande@duodecima.technology";
     github = "cartr";
diff --git a/pkgs/by-name/li/libctl/package.nix b/pkgs/by-name/li/libctl/package.nix
index 0ae65471c74c..8570e3d83158 100644
--- a/pkgs/by-name/li/libctl/package.nix
+++ b/pkgs/by-name/li/libctl/package.nix
@@ -33,6 +33,6 @@ stdenv.mkDerivation rec {
     mainProgram = "gen-ctl-io";
     homepage = "https://github.com/NanoComp/libctl";
     license = licenses.gpl2Only;
-    maintainers = with maintainers; [ carpinchomug ];
+    maintainers = [ ];
   };
 }

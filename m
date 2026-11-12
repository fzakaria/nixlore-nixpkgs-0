From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] gerrit_3_12: drop
Date: Thu, 12 Nov 2026 14:44:06 +0000
Message-ID: <587222.patch.28e011c3e7e2@nixpkgs.nixlore.dev>
In-Reply-To: <587222@nixpkgs.nixlore.dev>
References: <587222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587222/commits/28e011c3e7e230300181380baa11c4b2f8a9d664
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drop it since Gerrit 3.12 got EOL now.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/ge/gerrit/3_12.nix | 6 ------
 pkgs/top-level/all-packages.nix | 2 --
 2 files changed, 8 deletions(-)
 delete mode 100644 pkgs/by-name/ge/gerrit/3_12.nix

diff --git a/pkgs/by-name/ge/gerrit/3_12.nix b/pkgs/by-name/ge/gerrit/3_12.nix
deleted file mode 100644
index 5ae966a32e0f..000000000000
--- a/pkgs/by-name/ge/gerrit/3_12.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-{ callPackage }:
-
-callPackage ./generic.nix {
-  version = "3.12.11";
-  hash = "sha256-ZBr9Av6SJgAZNdzZl/qXK8+iQFDbhzv+D/mrM9A1Oo0=";
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5e5e59483a6e..95dcea640385 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1043,8 +1043,6 @@ with pkgs;
 
   forgejo-lts = callPackage ../by-name/fo/forgejo/lts.nix { };
 
-  gerrit_3_12 = callPackage ../by-name/ge/gerrit/3_12.nix { };
-
   gerrit_3_13 = callPackage ../by-name/ge/gerrit/3_13.nix { };
 
   gerrit_3_14 = callPackage ../by-name/ge/gerrit/3_14.nix { };

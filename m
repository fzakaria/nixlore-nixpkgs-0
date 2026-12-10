From: "Katherine Jennifer Jamison" <axertheaxe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: remove axertheaxe
Date: Thu, 10 Dec 2026 20:37:37 +0000
Message-ID: <600489.patch.9ae2da4ee238@nixpkgs.nixlore.dev>
In-Reply-To: <600489@nixpkgs.nixlore.dev>
References: <600489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600489/commits/9ae2da4ee238e3b16ee530bfcb29248d927a68a1
X-GitHub-Login: AxerTheAxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive.
---
 maintainers/maintainer-list.nix               | 6 ------
 pkgs/os-specific/linux/kernel/zen-kernels.nix | 1 -
 2 files changed, 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3c40525263db..75e8156c6e92 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3134,12 +3134,6 @@
     githubId = 114652332;
     email = "git@leon-hubrich.de";
   };
-  axertheaxe = {
-    email = "axertheaxe@proton.me";
-    github = "AxerTheAxe";
-    githubId = 99703210;
-    name = "Katherine Jamison";
-  };
   axka = {
     name = "Axel Karjalainen";
     email = "axel@axka.fi";
diff --git a/pkgs/os-specific/linux/kernel/zen-kernels.nix b/pkgs/os-specific/linux/kernel/zen-kernels.nix
index a95624287493..1a29ea9ef0b2 100644
--- a/pkgs/os-specific/linux/kernel/zen-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/zen-kernels.nix
@@ -90,7 +90,6 @@ buildLinux (
       maintainers = with lib.maintainers; [
         thiagokokada
         jerrysm64
-        axertheaxe
         eljamm
       ];
       teams = [ ];

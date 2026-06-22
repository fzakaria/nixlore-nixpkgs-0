From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_git: 23.0.0-unstable-2026-06-14 -> 23.0.0-unstable-2026-06-21
Date: Mon, 22 Jun 2026 11:31:49 +0000
Message-ID: <534222.patch.c87158160b21@nixpkgs.nixlore.dev>
In-Reply-To: <534222@nixpkgs.nixlore.dev>
References: <534222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534222/commits/c87158160b2186a48a9b8f749b1a982819d7a87a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c583625dd786b928038ffcea11e09dac701872aa)
---
 pkgs/development/compilers/llvm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index 88a0db6b77b9..9eb422081074 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -28,9 +28,9 @@ let
     "21.1.8".officialRelease.sha256 = "sha256-pgd8g9Yfvp7abjCCKSmIn1smAROjqtfZaJkaUkBSKW0=";
     "22.1.5".officialRelease.sha256 = "sha256-eunfMOH+HVpefZJ+CG7hXDoM+pi6iYvHpD3DoSAsjoE=";
     "23.0.0-git".gitRelease = {
-      rev = "625facd4375f6bfa5de501d0559bd262062e2dc3";
-      rev-version = "23.0.0-unstable-2026-06-14";
-      sha256 = "sha256-myNSe9+nBTd28BnEmq+Ysp0kiY6KtOJSmbnGjQgGxRI=";
+      rev = "d1744cf76fbea0c407c5e793a380ffca4e5829be";
+      rev-version = "23.0.0-unstable-2026-06-21";
+      sha256 = "sha256-gtfU3pO3xiZtxz/iRmkWnaEx/DEomkOi9r6jsCbLOgQ=";
     };
   }
   // llvmVersions;

From: "Oskar" <115482671+oskarwires@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/42] claude-code,claude-code-bin: add oskarwires as maintainer
Date: Wed, 06 May 2026 06:56:20 +0000
Message-ID: <517156.patch.669db7bb49f3@nixpkgs.nixlore.dev>
In-Reply-To: <517156@nixpkgs.nixlore.dev>
References: <517156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517156/commits/669db7bb49f31dce03e0a46bcddd61933ce4d29d
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 07c555d0c68eb7edc16dec3728fdaffa37722813)
---
 pkgs/by-name/cl/claude-code-bin/package.nix | 3 ++-
 pkgs/by-name/cl/claude-code/package.nix     | 1 +
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cl/claude-code-bin/package.nix b/pkgs/by-name/cl/claude-code-bin/package.nix
index 4d16fa39d8fd..bd80643754fb 100644
--- a/pkgs/by-name/cl/claude-code-bin/package.nix
+++ b/pkgs/by-name/cl/claude-code-bin/package.nix
@@ -95,8 +95,9 @@ stdenv.mkDerivation (finalAttrs: {
       "x86_64-linux"
     ];
     maintainers = with lib.maintainers; [
-      xiaoxiangmoe
       mirkolenz
+      oskarwires
+      xiaoxiangmoe
     ];
     mainProgram = "claude";
   };
diff --git a/pkgs/by-name/cl/claude-code/package.nix b/pkgs/by-name/cl/claude-code/package.nix
index b1ae86ef34d1..e8b1197308e1 100644
--- a/pkgs/by-name/cl/claude-code/package.nix
+++ b/pkgs/by-name/cl/claude-code/package.nix
@@ -83,6 +83,7 @@ buildNpmPackage (finalAttrs: {
       malo
       markus1189
       omarjatoi
+      oskarwires
       xiaoxiangmoe
     ];
     mainProgram = "claude";

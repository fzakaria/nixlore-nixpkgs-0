From: "Oskar" <115482671+oskarwires@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] claude-code,claude-code-bin: add oskarwires as maintainer
Date: Thu, 16 Apr 2026 17:07:41 +0000
Message-ID: <510655.patch.07c555d0c68e@nixpkgs.nixlore.dev>
In-Reply-To: <510655@nixpkgs.nixlore.dev>
References: <510655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510655/commits/07c555d0c68eb7edc16dec3728fdaffa37722813
X-GitHub-Login: oskarwires
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
index da3ce409d799..e691810491f3 100644
--- a/pkgs/by-name/cl/claude-code/package.nix
+++ b/pkgs/by-name/cl/claude-code/package.nix
@@ -81,6 +81,7 @@ buildNpmPackage (finalAttrs: {
       malo
       markus1189
       omarjatoi
+      oskarwires
       xiaoxiangmoe
     ];
     mainProgram = "claude";

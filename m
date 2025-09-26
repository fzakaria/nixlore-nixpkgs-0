From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] museum: add maintainer iedame
Date: Fri, 26 Sep 2025 00:10:58 +0000
Message-ID: <446194.patch.ee50b8a8a44e@nixpkgs.nixlore.dev>
In-Reply-To: <446194@nixpkgs.nixlore.dev>
References: <446194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446194/commits/ee50b8a8a44eb182c557d8564f0d88297430dbcc
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 112fe4a3f5aae6b0934caf33b13c73afb6bde252)
---
 pkgs/by-name/mu/museum/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mu/museum/package.nix b/pkgs/by-name/mu/museum/package.nix
index ca4fccd5251b..ed603cb918d4 100644
--- a/pkgs/by-name/mu/museum/package.nix
+++ b/pkgs/by-name/mu/museum/package.nix
@@ -54,6 +54,7 @@ buildGoModule rec {
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [
       pinpox
+      iedame
     ];
     mainProgram = "museum";
     platforms = lib.platforms.linux;

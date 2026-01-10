From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] code-cursor: add qweered to maintainers
Date: Sat, 10 Jan 2026 10:26:54 +0000
Message-ID: <478688.patch.0fa00a9f4fee@nixpkgs.nixlore.dev>
In-Reply-To: <478688@nixpkgs.nixlore.dev>
References: <478688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478688/commits/0fa00a9f4feedfb7271a8cb4df9776183df6bc2f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9e63314ca88e58e8bd090ae8cec7647199417296)
---
 pkgs/by-name/co/code-cursor/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
index 3aaf8c3dd69b..126a7929ef38 100644
--- a/pkgs/by-name/co/code-cursor/package.nix
+++ b/pkgs/by-name/co/code-cursor/package.nix
@@ -70,6 +70,7 @@ in
     maintainers = with lib.maintainers; [
       aspauldingcode
       prince213
+      qweered
     ];
     platforms = [
       "aarch64-linux"

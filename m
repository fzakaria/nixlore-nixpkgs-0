From: "Aliaksandr" <41731334+qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Update pkgs/by-name/ba/bashNonInteractive/package.nix
Date: Thu, 04 Dec 2025 00:18:17 +0000
Message-ID: <467654.patch.6b545af868b0@nixpkgs.nixlore.dev>
In-Reply-To: <467654@nixpkgs.nixlore.dev>
References: <467654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467654/commits/6b545af868b0a2c49ccc02b1a02f33666c903986
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Copilot <175728472+Copilot@users.noreply.github.com>
---
 pkgs/by-name/ba/bashNonInteractive/package.nix | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/pkgs/by-name/ba/bashNonInteractive/package.nix b/pkgs/by-name/ba/bashNonInteractive/package.nix
index 09029b5fde94..09be07ac5dde 100644
--- a/pkgs/by-name/ba/bashNonInteractive/package.nix
+++ b/pkgs/by-name/ba/bashNonInteractive/package.nix
@@ -3,11 +3,4 @@
   bash,
 }:
 
-let
-  bashNonInteractive = lib.lowPrio (
-    bash.override {
-      interactive = false;
-    }
-  );
-in
-bashNonInteractive
+lib.lowPrio (bash.override { interactive = false; })

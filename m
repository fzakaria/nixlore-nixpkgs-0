From: "Aliaksandr" <41731334+qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Update pkgs/by-name/ba/bashFHS/package.nix
Date: Thu, 04 Dec 2025 00:18:14 +0000
Message-ID: <467654.patch.2b7842023348@nixpkgs.nixlore.dev>
In-Reply-To: <467654@nixpkgs.nixlore.dev>
References: <467654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467654/commits/2b7842023348cb62daea1a7fae19b68d0e906430
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Copilot <175728472+Copilot@users.noreply.github.com>
---
 pkgs/by-name/ba/bashFHS/package.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/by-name/ba/bashFHS/package.nix b/pkgs/by-name/ba/bashFHS/package.nix
index 78f687f858b5..c09b0e818da2 100644
--- a/pkgs/by-name/ba/bashFHS/package.nix
+++ b/pkgs/by-name/ba/bashFHS/package.nix
@@ -1,7 +1,2 @@
 { bash }:
-let
-  bashFHS = bash.override {
-    forFHSEnv = true;
-  };
-in
-bashFHS
+bash.override { forFHSEnv = true; }

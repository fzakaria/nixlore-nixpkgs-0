From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sgt-puzzles: add iedame to maintainers
Date: Thu, 03 Dec 2026 13:59:11 +0000
Message-ID: <597065.patch.d4c97eea366e@nixpkgs.nixlore.dev>
In-Reply-To: <597065@nixpkgs.nixlore.dev>
References: <597065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597065/commits/d4c97eea366e1ad600cfdee5db2196b90b7de8be
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/sg/sgt-puzzles/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sg/sgt-puzzles/package.nix b/pkgs/by-name/sg/sgt-puzzles/package.nix
index 2cf107397d5d..960481e5eee2 100644
--- a/pkgs/by-name/sg/sgt-puzzles/package.nix
+++ b/pkgs/by-name/sg/sgt-puzzles/package.nix
@@ -111,6 +111,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Simon Tatham's portable puzzle collection";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
+      iedame
       raskin
       tomfitzhenry
     ];

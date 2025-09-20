From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] forgejo-lts: 11.0.5 -> 11.0.6
Date: Sat, 20 Sep 2025 14:05:24 +0000
Message-ID: <444646.patch.07b0aed8b715@nixpkgs.nixlore.dev>
In-Reply-To: <444646@nixpkgs.nixlore.dev>
References: <444646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444646/commits/07b0aed8b715a21e6121a79bbcdb52c273ceab0f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Contains 1 security fix.

https://codeberg.org/forgejo/forgejo/releases/tag/v11.0.6

https://codeberg.org/forgejo/forgejo/src/commit/177c711b80576b19b14bbefae563763c66804738/release-notes-published/11.0.6.md
(cherry picked from commit 62310174dc8054399a2b6ba626e51173a5886f3d)
---
 pkgs/by-name/fo/forgejo/lts.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fo/forgejo/lts.nix b/pkgs/by-name/fo/forgejo/lts.nix
index 8572f2b421d5..86d29a924da5 100644
--- a/pkgs/by-name/fo/forgejo/lts.nix
+++ b/pkgs/by-name/fo/forgejo/lts.nix
@@ -1,6 +1,6 @@
 import ./generic.nix {
-  version = "11.0.5";
-  hash = "sha256-r1PR2WfJUvt+5K9RQi+9+xJmhtpqP6cGzEk77DiZUlE=";
+  version = "11.0.6";
+  hash = "sha256-7rX0B1db0HbZa/em3hX+yzAi4rqsDysJPx3dIInGxpY=";
   npmDepsHash = "sha256-1lY08jBTx3DRhoaup02076EL9n85y57WCsS/cNcM4aw=";
   vendorHash = "sha256-Jh8u+iCBhYdKcLj4IzcKtJBnzvclvUeYbR/hjMN+cPs=";
   lts = true;

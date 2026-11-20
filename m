From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] git-sync: add tomodachi94 to maintainers
Date: Fri, 20 Nov 2026 22:57:50 +0000
Message-ID: <591056.patch.1893d4c5918e@nixpkgs.nixlore.dev>
In-Reply-To: <591056@nixpkgs.nixlore.dev>
References: <591056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591056/commits/1893d4c5918e2fab2189b9c6c745e683431a3139
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a5153de8a775c1f1c79b0496fb5a90f1f5499d6b)
---
 pkgs/by-name/gi/git-sync/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git-sync/package.nix b/pkgs/by-name/gi/git-sync/package.nix
index fe869a188a09..86f102372432 100644
--- a/pkgs/by-name/gi/git-sync/package.nix
+++ b/pkgs/by-name/gi/git-sync/package.nix
@@ -69,7 +69,10 @@ stdenv.mkDerivation {
   meta = {
     description = "Script to automatically synchronize a git repository";
     homepage = "https://github.com/simonthum/git-sync";
-    maintainers = with lib.maintainers; [ imalison ];
+    maintainers = with lib.maintainers; [
+      tomodachi94
+      imalison
+    ];
     license = lib.licenses.cc0;
     platforms = with lib.platforms; unix;
   };

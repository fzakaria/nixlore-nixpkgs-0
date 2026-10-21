From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop rbasso
Date: Wed, 21 Oct 2026 22:32:15 +0000
Message-ID: <577073.patch.c67f8181838a@nixpkgs.nixlore.dev>
In-Reply-To: <577073@nixpkgs.nixlore.dev>
References: <577073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577073/commits/c67f8181838a312ce91611647cc58b1f7a4d27ad
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive since 2018, see https://github.com/NixOS/nixpkgs/issues/576595

Assisted-by: Claude Code (claude-opus-5-5)
---
 maintainers/maintainer-list.nix      | 6 ------
 pkgs/by-name/ex/exercism/package.nix | 5 +----
 2 files changed, 1 insertion(+), 10 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8b53c3f251ec..280d78729559 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -24678,12 +24678,6 @@
     githubId = 7775707;
     name = "RB";
   };
-  rbasso = {
-    email = "rbasso@sharpgeeks.net";
-    github = "rbasso";
-    githubId = 16487165;
-    name = "Rafael Basso";
-  };
   rbreslow = {
     name = "Rocky Breslow";
     github = "rbreslow";
diff --git a/pkgs/by-name/ex/exercism/package.nix b/pkgs/by-name/ex/exercism/package.nix
index f8fed453f87d..5e0abadd2c69 100644
--- a/pkgs/by-name/ex/exercism/package.nix
+++ b/pkgs/by-name/ex/exercism/package.nix
@@ -38,10 +38,7 @@ buildGoModule (finalAttrs: {
     inherit (finalAttrs.src.meta) homepage;
     description = "Go based command line tool for exercism.io";
     license = lib.licenses.mit;
-    maintainers = [
-      lib.maintainers.rbasso
-      lib.maintainers.nobbz
-    ];
+    maintainers = [ lib.maintainers.nobbz ];
     mainProgram = "exercism";
   };
 })

From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop aaronschif
Date: Wed, 21 Oct 2026 22:08:19 +0000
Message-ID: <577055.patch.f77562f1b937@nixpkgs.nixlore.dev>
In-Reply-To: <577055@nixpkgs.nixlore.dev>
References: <577055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577055/commits/f77562f1b937e9b12ece2ebb9b134ed0432b97bb
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive since 2018, see https://github.com/NixOS/nixpkgs/issues/576595

Assisted-by: Claude Code (claude-opus-5-5)
---
 maintainers/maintainer-list.nix      | 6 ------
 pkgs/by-name/ho/homesick/package.nix | 5 +----
 2 files changed, 1 insertion(+), 10 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8b53c3f251ec..db0abc5a6475 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -498,12 +498,6 @@
     githubId = 806876;
     name = "Aaron Jheng";
   };
-  aaronschif = {
-    email = "aaronschif@gmail.com";
-    github = "aaronschif";
-    githubId = 2258953;
-    name = "Aaron Schif";
-  };
   aaschmid = {
     email = "service@aaschmid.de";
     github = "aaschmid";
diff --git a/pkgs/by-name/ho/homesick/package.nix b/pkgs/by-name/ho/homesick/package.nix
index 2af627ba9b20..5a4499a3c3b3 100644
--- a/pkgs/by-name/ho/homesick/package.nix
+++ b/pkgs/by-name/ho/homesick/package.nix
@@ -26,10 +26,7 @@ bundlerEnv {
     '';
     homepage = "https://github.com/technicalpickles/homesick";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      aaronschif
-      nicknovitski
-    ];
+    maintainers = with lib.maintainers; [ nicknovitski ];
     platforms = lib.platforms.unix;
     mainProgram = "homesick";
   };

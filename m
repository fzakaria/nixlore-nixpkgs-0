From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop heel
Date: Wed, 21 Oct 2026 22:02:05 +0000
Message-ID: <577050.patch.1163c9f20cf9@nixpkgs.nixlore.dev>
In-Reply-To: <577050@nixpkgs.nixlore.dev>
References: <577050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577050/commits/1163c9f20cf9caf3b0eddb7b3a099c94a001b7f4
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive since 2017, see https://github.com/NixOS/nixpkgs/issues/576595

Assisted-by: Claude Code (claude-opus-5-5)
---
 maintainers/maintainer-list.nix             | 6 ------
 pkgs/by-name/te/terminal-parrot/package.nix | 2 +-
 2 files changed, 1 insertion(+), 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8b53c3f251ec..93f10809647a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -11461,12 +11461,6 @@
     githubId = 2427959;
     name = "Hector Jusforgues";
   };
-  heel = {
-    email = "parizhskiy@gmail.com";
-    github = "HeeL";
-    githubId = 287769;
-    name = "Sergii Paryzhskyi";
-  };
   hehongbo = {
     name = "Hongbo";
     github = "hehongbo";
diff --git a/pkgs/by-name/te/terminal-parrot/package.nix b/pkgs/by-name/te/terminal-parrot/package.nix
index 474beec19cb7..ce7de58e1413 100644
--- a/pkgs/by-name/te/terminal-parrot/package.nix
+++ b/pkgs/by-name/te/terminal-parrot/package.nix
@@ -23,7 +23,7 @@ buildGoModule (finalAttrs: {
     description = "Shows colorful, animated party parrot in your terminal";
     homepage = "https://github.com/jmhobbs/terminal-parrot";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.heel ];
+    maintainers = [ ];
     mainProgram = "terminal-parrot";
   };
 })

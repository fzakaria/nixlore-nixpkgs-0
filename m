From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop ellis
Date: Wed, 21 Oct 2026 19:48:57 +0000
Message-ID: <576975.patch.bd48e7def222@nixpkgs.nixlore.dev>
In-Reply-To: <576975@nixpkgs.nixlore.dev>
References: <576975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576975/commits/bd48e7def222c8adc2ec52961cdb599167455f3b
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive since 2016, see https://github.com/NixOS/nixpkgs/issues/576595

Assisted-by: Claude Code (claude-opus-5-5)
---
 maintainers/maintainer-list.nix               | 6 ------
 pkgs/by-name/gi/git-remote-gcrypt/package.nix | 5 +----
 2 files changed, 1 insertion(+), 10 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8b53c3f251ec..aede14e7c43e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8504,12 +8504,6 @@
     githubId = 48104179;
     name = "Elliott Villars";
   };
-  ellis = {
-    email = "nixos@ellisw.net";
-    github = "ellis";
-    githubId = 97852;
-    name = "Ellis Whitehead";
-  };
   elnudev = {
     email = "elnu@elnu.com";
     github = "ElnuDev";
diff --git a/pkgs/by-name/gi/git-remote-gcrypt/package.nix b/pkgs/by-name/gi/git-remote-gcrypt/package.nix
index c7401bf7c92e..36b51b705101 100644
--- a/pkgs/by-name/gi/git-remote-gcrypt/package.nix
+++ b/pkgs/by-name/gi/git-remote-gcrypt/package.nix
@@ -55,10 +55,7 @@ stdenv.mkDerivation rec {
     homepage = "https://spwhitton.name/tech/code/git-remote-gcrypt";
     description = "Git remote helper for GPG-encrypted remotes";
     license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [
-      ellis
-      montag451
-    ];
+    maintainers = with lib.maintainers; [ montag451 ];
     platforms = lib.platforms.unix;
     mainProgram = "git-remote-gcrypt";
   };

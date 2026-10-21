From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop exlevan
Date: Wed, 21 Oct 2026 19:28:02 +0000
Message-ID: <576963.patch.88a7c5d2b165@nixpkgs.nixlore.dev>
In-Reply-To: <576963@nixpkgs.nixlore.dev>
References: <576963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576963/commits/88a7c5d2b1654d806f9fdcb4578b788c4b485867
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive since 2014, see https://github.com/NixOS/nixpkgs/issues/576595

Assisted-by: Claude Code (claude-opus-5-5)
---
 maintainers/maintainer-list.nix       | 6 ------
 pkgs/by-name/pa/pasystray/package.nix | 5 +----
 2 files changed, 1 insertion(+), 10 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8b53c3f251ec..171bf420de0d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9156,12 +9156,6 @@
     githubId = 449463;
     name = "Reno Reckling";
   };
-  exlevan = {
-    email = "exlevan@gmail.com";
-    github = "exlevan";
-    githubId = 873530;
-    name = "Alexey Levan";
-  };
   exploitoverload = {
     email = "nix@exploitoverload.com";
     github = "exploitoverload";
diff --git a/pkgs/by-name/pa/pasystray/package.nix b/pkgs/by-name/pa/pasystray/package.nix
index 80f45284003c..49fefdebb3cf 100644
--- a/pkgs/by-name/pa/pasystray/package.nix
+++ b/pkgs/by-name/pa/pasystray/package.nix
@@ -66,10 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "PulseAudio system tray";
     homepage = "https://github.com/christophgysin/pasystray";
     license = lib.licenses.lgpl21Plus;
-    maintainers = with lib.maintainers; [
-      exlevan
-      kamilchm
-    ];
+    maintainers = with lib.maintainers; [ kamilchm ];
     platforms = lib.platforms.linux;
     mainProgram = "pasystray";
   };

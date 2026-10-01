From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] commit: fix license
Date: Thu, 01 Oct 2026 19:46:38 +0000
Message-ID: <569148.patch.f1087fc95d77@nixpkgs.nixlore.dev>
In-Reply-To: <569148@nixpkgs.nixlore.dev>
References: <569148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569148/commits/f1087fc95d77e4bdd5a47887df187529e452158b
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/sonnyp/Commit/blob/2cd9a1a00bc25e34f8f6c8a6cc5c1ffd63e6e84b/data/re.sonny.Commit.metainfo.xml#L11
---
 pkgs/by-name/co/commit/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/commit/package.nix b/pkgs/by-name/co/commit/package.nix
index 093b16de4b0c..2e49d8370ae0 100644
--- a/pkgs/by-name/co/commit/package.nix
+++ b/pkgs/by-name/co/commit/package.nix
@@ -79,7 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Git commit message editor";
     homepage = "https://github.com/sonnyp/Commit";
-    license = lib.licenses.gpl3Only;
+    license = lib.licenses.gpl3Plus;
     teams = [ lib.teams.gnome-circle ];
     mainProgram = "re.sonny.Commit";
     platforms = lib.platforms.linux;

From: "1letme" <201910754+1letme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tail-tray: 0.2.35 -> 0.2.36
Date: Mon, 05 Oct 2026 22:37:17 +0000
Message-ID: <570650.patch.77ec98fd0d33@nixpkgs.nixlore.dev>
In-Reply-To: <570650@nixpkgs.nixlore.dev>
References: <570650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570650/commits/77ec98fd0d33e71629ecc30f5e4112a9cb9ff7a8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit 5b6860bbfb3d3d60439ebd92bbe3e44375354652)
---
 pkgs/by-name/ta/tail-tray/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/tail-tray/package.nix b/pkgs/by-name/ta/tail-tray/package.nix
index 472a3d964333..3b2a8e7940ea 100644
--- a/pkgs/by-name/ta/tail-tray/package.nix
+++ b/pkgs/by-name/ta/tail-tray/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tail-tray";
-  version = "0.2.35";
+  version = "0.2.36";
 
   src = fetchFromGitHub {
     owner = "SneWs";
     repo = "tail-tray";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iv4uWeF3fHnuaqt1TWOT8rPeO5jG2a22ZzK+X+KJF90=";
+    hash = "sha256-J6UpyhNT46Hi7lN9dPjr8UR2pJCdbMF3eFSplbk4oMk=";
   };
 
   nativeBuildInputs = with kdePackages; [

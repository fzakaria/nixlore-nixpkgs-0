From: "Michael Bryniarski" <michael.bryniarski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] smartgit: 26.1.052 -> 26.1.055
Date: Fri, 25 Sep 2026 22:25:34 +0000
Message-ID: <566988.patch.d898467527ed@nixpkgs.nixlore.dev>
In-Reply-To: <566988@nixpkgs.nixlore.dev>
References: <566988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566988/commits/d898467527ed3eddee74c17e5ecab5cd43315d60
X-GitHub-Login: northbymidwest
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://www.smartgit.dev/changelogs/changelog-26.1.txt
Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/sm/smartgit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sm/smartgit/package.nix b/pkgs/by-name/sm/smartgit/package.nix
index 6f07585cf8dd..37d393e04754 100644
--- a/pkgs/by-name/sm/smartgit/package.nix
+++ b/pkgs/by-name/sm/smartgit/package.nix
@@ -17,13 +17,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "smartgit";
-  version = "26.1.052";
+  version = "26.1.055";
 
   src = fetchurl {
     url = "https://download.smartgit.dev/smartgit/smartgit-${
       builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version
     }-no-git-linux-amd64.tar.gz";
-    hash = "sha256-7fROWENB++s33v5TmSw94o3HimSMHr5nHsq4TJq2vac=";
+    hash = "sha256-NuFVvWqtFS/8EYa5+oNwo3IJfPlG+wqI6A4e7l8ZzeI=";
   };
 
   nativeBuildInputs = [ wrapGAppsHook3 ];

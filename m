From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protonplus: 0.6.8 -> 0.6.10
Date: Sun, 06 Dec 2026 09:17:38 +0000
Message-ID: <598258.patch.cd805319933e@nixpkgs.nixlore.dev>
In-Reply-To: <598258@nixpkgs.nixlore.dev>
References: <598258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598258/commits/cd805319933eb5895c3b47421adf8965ee911e81
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/pr/protonplus/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pr/protonplus/package.nix b/pkgs/by-name/pr/protonplus/package.nix
index 780f98ece41e..98865bcf60c8 100644
--- a/pkgs/by-name/pr/protonplus/package.nix
+++ b/pkgs/by-name/pr/protonplus/package.nix
@@ -17,19 +17,19 @@
   libarchive,
   libgee,
   libsoup_3,
+  libyaml,
   sdl3,
-  libnotify,
-  appstream,
+  sqlite,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "protonplus";
-  version = "0.6.8";
+  version = "0.6.10";
 
   src = fetchFromGitHub {
     owner = "Vysp3r";
     repo = "protonplus";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-W43vUD2YpF59REIps4ZxWnysf5Ngb2D5PeVUukN9EVc=";
+    hash = "sha256-4o7pbUpW4Lf27ObtHDnEHFhrOvJVxdvBbDFTTTrbYU4=";
   };
 
   nativeBuildInputs = [
@@ -50,9 +50,9 @@ stdenv.mkDerivation (finalAttrs: {
     libarchive
     libgee
     libsoup_3
+    libyaml
     sdl3
-    libnotify
-    appstream
+    sqlite
   ];
 
   passthru = {

From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update configuration.chapter.md
Date: Mon, 31 Aug 2026 07:20:39 +0000
Message-ID: <558271.patch.f321247d219c@nixpkgs.nixlore.dev>
In-Reply-To: <558271@nixpkgs.nixlore.dev>
References: <558271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558271/commits/f321247d219ce750aad98e530f45eed97371be20
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package silver-searcher mentioned in the documentation was removed from nixpgks, which means following the instructions would result in errors confusing the prospective users. Replaced it with a similar programme.
---
 doc/using/configuration.chapter.md | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md
index 98f5d76250d9..475f22117f3a 100644
--- a/doc/using/configuration.chapter.md
+++ b/doc/using/configuration.chapter.md
@@ -265,7 +265,7 @@ source: ../config-options.json
 
 ### Build an environment {#sec-building-environment}
 
-Using `packageOverrides`, it is possible to manage packages declaratively. This means that we can list all of our desired packages within a declarative Nix expression. For example, to have `aspell`, `bc`, `ffmpeg`, `coreutils`, `gdb`, `nix`, `emscripten`, `jq`, `nox`, and `silver-searcher`, we could use the following in `~/.config/nixpkgs/config.nix`:
+Using `packageOverrides`, it is possible to manage packages declaratively. This means that we can list all of our desired packages within a declarative Nix expression. For example, to have `aspell`, `bc`, `ffmpeg`, `coreutils`, `gdb`, `nix`, `emscripten`, `jq`, `nox`, and `ugrep`, we could use the following in `~/.config/nixpkgs/config.nix`:
 
 ```nix
 {
@@ -283,7 +283,7 @@ Using `packageOverrides`, it is possible to manage packages declaratively. This
           emscripten
           jq
           nox
-          silver-searcher
+          ugrep
         ];
       };
     };
@@ -308,7 +308,7 @@ To install it into our environment, you can just run `nix-env -iA nixpkgs.myPack
           emscripten
           jq
           nox
-          silver-searcher
+          ugrep
         ];
         pathsToLink = [
           "/share"
@@ -340,7 +340,7 @@ After building that new environment, look through `~/.nix-profile` to make sure
           emscripten
           jq
           nox
-          silver-searcher
+          ugrep
         ];
         pathsToLink = [
           "/share/man"
@@ -381,7 +381,7 @@ This provides us with some useful documentation for using our packages.  However
         emscripten
         jq
         nox
-        silver-searcher
+        ugrep
       ];
       pathsToLink = [
         "/share/man"
@@ -441,7 +441,7 @@ Configuring GNU info is a little bit trickier than man pages. To work correctly,
         emscripten
         jq
         nox
-        silver-searcher
+        ugrep
         texinfoInteractive
       ];
       pathsToLink = [

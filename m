From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/45] release: drop darwin.linux-builder
Date: Fri, 11 Sep 2026 10:53:47 +0000
Message-ID: <562242.patch.342b4358b47d@nixpkgs.nixlore.dev>
In-Reply-To: <562242@nixpkgs.nixlore.dev>
References: <562242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562242/commits/342b4358b47d17438dd554488c004c114b52e84d
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It wouldn't eval anymore.  See the discussion on:
https://github.com/NixOS/nixpkgs/pull/552774
---
 pkgs/top-level/release.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index a6b22fba574e..d7112f3d536f 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -138,7 +138,6 @@ let
             jobs.stdenv.aarch64-darwin
             jobs.vim.aarch64-darwin
             jobs.cachix.aarch64-darwin
-            jobs.darwin.linux-builder.aarch64-darwin
 
             # UI apps
             # jobs.firefox-unwrapped.aarch64-darwin
@@ -221,7 +220,6 @@ let
         jobs.vim.aarch64-darwin
         jobs.inkscape.aarch64-darwin
         jobs.qt5.qtmultimedia.aarch64-darwin
-        jobs.darwin.linux-builder.aarch64-darwin
         /*
           jobs.tests.cc-wrapper.default.aarch64-darwin
           jobs.tests.cc-wrapper.llvmPackages.clang.aarch64-darwin

From: "John Chadwick" <john@jchw.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wlroots_0_20: fix dupe lcms2 dependency
Date: Mon, 30 Mar 2026 23:30:39 +0000
Message-ID: <505136.patch.b5c40c9b5f6c@nixpkgs.nixlore.dev>
In-Reply-To: <505136@nixpkgs.nixlore.dev>
References: <505136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505136/commits/b5c40c9b5f6cea7338cee571b53782a5eb8997f5
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/wlroots/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/libraries/wlroots/default.nix b/pkgs/development/libraries/wlroots/default.nix
index 130abdcbbb5b..57b0bc594df3 100644
--- a/pkgs/development/libraries/wlroots/default.nix
+++ b/pkgs/development/libraries/wlroots/default.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitLab,
-  fetchpatch,
   meson,
   ninja,
   pkg-config,
@@ -176,8 +175,5 @@ in
   wlroots_0_20 = generic {
     version = "0.20.0";
     hash = "sha256-hVJlJiJK6+9RkgkmQzUzb8ypVMqsNhbQG6KfeCvxtb0=";
-    extraBuildInputs = [
-      lcms2
-    ];
   };
 }

From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] godot/3/mono/update-glue-version.sh: specify shell for shellcheck
Date: Tue, 08 Sep 2026 19:40:46 +0000
Message-ID: <561397.patch.ba16ad48fd2c@nixpkgs.nixlore.dev>
In-Reply-To: <561397@nixpkgs.nixlore.dev>
References: <561397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561397/commits/ba16ad48fd2c067f133e44e1fdb6a20862f219d5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fed0095c5c8831ebd6e262aeb3a69d152cc44574)
---
 pkgs/development/tools/godot/3/mono/update-glue-version.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/godot/3/mono/update-glue-version.sh b/pkgs/development/tools/godot/3/mono/update-glue-version.sh
index 8c779b005f3f..ea7680ba1c16 100755
--- a/pkgs/development/tools/godot/3/mono/update-glue-version.sh
+++ b/pkgs/development/tools/godot/3/mono/update-glue-version.sh
@@ -1,5 +1,6 @@
 #! /usr/bin/env nix-shell
 #! nix-shell -i bash -p steam-run unzip wget
+# shellcheck shell=bash
 
 # This script updates the hard-coded glue_version in:
 #

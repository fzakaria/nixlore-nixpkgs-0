From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] f3d: 4.0.0 -> 4.0.1
Date: Sat, 31 Oct 2026 19:54:13 +0000
Message-ID: <581513.patch.29d7bab70b41@nixpkgs.nixlore.dev>
In-Reply-To: <581513@nixpkgs.nixlore.dev>
References: <581513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581513/commits/29d7bab70b416130a40dda80a0ad743c794d5be6
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/f3d-app/f3d/compare/v4.0.0...v4.0.1

Changelog: https://github.com/f3d-app/f3d/releases/tag/v4.0.1
---
 pkgs/by-name/f3/f3d/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/f3/f3d/package.nix b/pkgs/by-name/f3/f3d/package.nix
index 335b5d70bceb..74932a962084 100644
--- a/pkgs/by-name/f3/f3d/package.nix
+++ b/pkgs/by-name/f3/f3d/package.nix
@@ -22,7 +22,7 @@
 
 stdenv.mkDerivation rec {
   pname = "f3d";
-  version = "4.0.0";
+  version = "4.0.1";
 
   outputs = [ "out" ] ++ lib.optionals withManual [ "man" ];
 
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
     owner = "f3d-app";
     repo = "f3d";
     tag = "v${version}";
-    hash = "sha256-C58+KnwfWBv+2m6b1f0Sg47kId6OKczRVW3FRUWZlEE=";
+    hash = "sha256-W1AMS4B+If9Q8qJf5UHPJy8lrrxkHzgLKp2j51Xct+E=";
     fetchLFS = true;
   };
 

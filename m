From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deezer-desktop: 7.1.330 -> 8.0.10
Date: Mon, 02 Nov 2026 20:32:04 +0000
Message-ID: <582397.patch.ef15dc3a6e4d@nixpkgs.nixlore.dev>
In-Reply-To: <582397@nixpkgs.nixlore.dev>
References: <582397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582397/commits/ef15dc3a6e4d745ab41d59fcaf0d00a42fd33765
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b22ed5aac4b1afe947356073766dd4fc87a68502)
---
 pkgs/by-name/de/deezer-desktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/de/deezer-desktop/package.nix b/pkgs/by-name/de/deezer-desktop/package.nix
index 64bf5807fa14..8e78f5699a76 100644
--- a/pkgs/by-name/de/deezer-desktop/package.nix
+++ b/pkgs/by-name/de/deezer-desktop/package.nix
@@ -8,15 +8,15 @@
 }:
 
 let
-  version = "7.1.330";
+  version = "8.0.10";
   srcs = {
     x86_64-linux = fetchurl {
       url = "https://github.com/aunetx/deezer-linux/releases/download/v${version}/deezer-desktop-${version}-x64.tar.xz";
-      hash = "sha256-DZ5BjNJYS0Ke7Cgc0xCjojbUWpMfOR5lKOMyN4gOhIA=";
+      hash = "sha256-F6ntRk1BzRg3LVTw4cY753Z8udipet0jb5I3rMrK0Zk=";
     };
     aarch64-linux = fetchurl {
       url = "https://github.com/aunetx/deezer-linux/releases/download/v${version}/deezer-desktop-${version}-arm64.tar.xz";
-      hash = "sha256-oKDwECjatV/dT/cnGN6Sk6RTIVDiKI8R0AAYmRvVlmo=";
+      hash = "sha256-r9AVnFm6/SH/LuGmtn5N18VjthvNg5u1GhM4dL3pHDU=";
     };
   };
 

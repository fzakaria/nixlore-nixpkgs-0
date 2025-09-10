From: "Heinz Deinhart" <heinz@nix.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ddnet 19.3 -> 19.4
Date: Wed, 10 Sep 2025 14:07:08 +0000
Message-ID: <441785.patch.5572df1ad724@nixpkgs.nixlore.dev>
In-Reply-To: <441785@nixpkgs.nixlore.dev>
References: <441785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441785/commits/5572df1ad724ac90e37609547b07002aef8c4201
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://ddnet.org/downloads/#19.4
https://github.com/ddnet/ddnet/compare/19.3...19.4
(cherry picked from commit 4810477cf2be4652e412b7eaa26251b7ec10f86b)
---
 pkgs/by-name/dd/ddnet/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dd/ddnet/package.nix b/pkgs/by-name/dd/ddnet/package.nix
index befd8986f69b..ea100c1b5341 100644
--- a/pkgs/by-name/dd/ddnet/package.nix
+++ b/pkgs/by-name/dd/ddnet/package.nix
@@ -32,13 +32,13 @@
 
 stdenv.mkDerivation rec {
   pname = "ddnet";
-  version = "19.3";
+  version = "19.4";
 
   src = fetchFromGitHub {
     owner = "ddnet";
     repo = "ddnet";
     tag = version;
-    hash = "sha256-8mCkzZPdLFGIlOkMiNDOxiQeEHa+k0BX9PMIPbjmW5k=";
+    hash = "sha256-x/QHTjtFX2j3CA9YAg7c09WTRnW0Y+1keu52RMLSSoA=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {

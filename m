From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nix-scheduler-hook: build with clangStdenv
Date: Tue, 06 Oct 2026 19:44:05 +0000
Message-ID: <571000.patch.b2d8feaf4e10@nixpkgs.nixlore.dev>
In-Reply-To: <571000@nixpkgs.nixlore.dev>
References: <571000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571000/commits/b2d8feaf4e101d3d275214ae2cf15e8cdb51a3d0
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Matches upstream default.nix.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ni/nix-scheduler-hook/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nix-scheduler-hook/package.nix b/pkgs/by-name/ni/nix-scheduler-hook/package.nix
index 155911b52c9e..e92bdd52f8ce 100644
--- a/pkgs/by-name/ni/nix-scheduler-hook/package.nix
+++ b/pkgs/by-name/ni/nix-scheduler-hook/package.nix
@@ -1,7 +1,7 @@
 {
   fetchFromGitHub,
   fetchFromCodeberg,
-  stdenv,
+  clangStdenv,
   lib,
   nixVersions,
   meson,
@@ -32,7 +32,7 @@ let
   };
   nix = nixVersions.nix_2_34;
 in
-stdenv.mkDerivation rec {
+clangStdenv.mkDerivation rec {
   pname = "nix-scheduler-hook";
   version = "0.11.0";
 

From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beamPackages.rebar3: 3.28.0 -> 3.28.1
Date: Tue, 08 Dec 2026 09:56:15 +0000
Message-ID: <599152.patch.dc7010887297@nixpkgs.nixlore.dev>
In-Reply-To: <599152@nixpkgs.nixlore.dev>
References: <599152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599152/commits/dc701088729778365d90401d077f2c31bca05252
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/erlang/rebar3/compare/3.28.0...3.28.1

Changelog: https://github.com/erlang/rebar3/releases/tag/3.28.1
(cherry picked from commit 1698022d6c0e7ac67a3389b4c42300660ef615c0)
---
 pkgs/development/tools/build-managers/rebar3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/build-managers/rebar3/default.nix b/pkgs/development/tools/build-managers/rebar3/default.nix
index 4c30ac6c068e..f71507adadc3 100644
--- a/pkgs/development/tools/build-managers/rebar3/default.nix
+++ b/pkgs/development/tools/build-managers/rebar3/default.nix
@@ -21,7 +21,7 @@ let
   deps = import ./rebar-deps.nix { inherit fetchFromGitHub fetchgit fetchHex; };
   rebar3 = stdenv.mkDerivation (finalAttrs: {
     pname = "rebar3";
-    version = "3.28.0";
+    version = "3.28.1";
 
     __structuredAttrs = true;
     strictDeps = true;
@@ -32,7 +32,7 @@ let
       owner = "erlang";
       repo = "rebar3";
       tag = finalAttrs.version;
-      sha256 = "bhNpZNBYVnM/81EERADvzUGkN9jIR7wPv/kXCC5tWO8=";
+      sha256 = "YQ1bkwddWuCbIJf8AAOpv44X431UgMtxzQQL6N71x9o=";
     };
 
     nativeBuildInputs = [

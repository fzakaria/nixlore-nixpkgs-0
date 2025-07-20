From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] astal.source: 0-unstable-2025-07-11 -> 0-unstable-2025-07-13
Date: Sun, 20 Jul 2025 09:58:44 +0000
Message-ID: <426867.patch.7d020e7fc984@nixpkgs.nixlore.dev>
In-Reply-To: <426867@nixpkgs.nixlore.dev>
References: <426867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426867/commits/7d020e7fc98401c92023559eb22cb92ded8a1829
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/astal/source.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/astal/source.nix b/pkgs/development/libraries/astal/source.nix
index be6aa94308ab..56636e07bb88 100644
--- a/pkgs/development/libraries/astal/source.nix
+++ b/pkgs/development/libraries/astal/source.nix
@@ -7,15 +7,15 @@ let
   originalDrv = fetchFromGitHub {
     owner = "Aylur";
     repo = "astal";
-    rev = "81eb3770965190024803ed6dd0fe35318da64831";
-    hash = "sha256-5Nr80lTZJ8ewuxIzRHc6E8L4LW4rdGZukiZyL7nOVSE=";
+    rev = "2c5eb54f39e1710c6e2c80915a240978beb3269a";
+    hash = "sha256-XULTToDUkIshNXEO+YP2mAHdQv8bxWDvKjbamBfOC8E=";
   };
 in
 originalDrv.overrideAttrs (
   final: prev: {
     name = "${final.pname}-${final.version}"; # fetchFromGitHub already defines name
     pname = "astal-source";
-    version = "0-unstable-2025-07-11";
+    version = "0-unstable-2025-07-13";
 
     meta = prev.meta // {
       description = "Building blocks for creating custom desktop shells (source)";

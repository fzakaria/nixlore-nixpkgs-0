From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ansel: 0-unstable-2025-12-23 -> 0-unstable-2026-01-06
Date: Tue, 06 Jan 2026 15:58:11 +0000
Message-ID: <477480.patch.48f46d0dea8f@nixpkgs.nixlore.dev>
In-Reply-To: <477480@nixpkgs.nixlore.dev>
References: <477480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477480/commits/48f46d0dea8fdf4eb9f04cb97887bfdfd7a060f6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ansel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/ansel/package.nix b/pkgs/by-name/an/ansel/package.nix
index 0bea220db8e5..771643576542 100644
--- a/pkgs/by-name/an/ansel/package.nix
+++ b/pkgs/by-name/an/ansel/package.nix
@@ -82,13 +82,13 @@ let
 in
 stdenv.mkDerivation {
   pname = "ansel";
-  version = "0-unstable-2025-12-23";
+  version = "0-unstable-2026-01-06";
 
   src = fetchFromGitHub {
     owner = "aurelienpierreeng";
     repo = "ansel";
-    rev = "2ff9984637cbce06f943919ae37fd0e08d8d5d9e";
-    hash = "sha256-bxEvm6WdBLzf3bi3OqSKvphseKKLPJi8iYJ1A1fHt2Q=";
+    rev = "b9a2bbdea71aa8114e2de0d6e944d322ead76a97";
+    hash = "sha256-364KKrs0g6VgmyTKDhHVYUK+VERc32qFAbxZAjXG4kU=";
     fetchSubmodules = true;
   };
 

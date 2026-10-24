From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] unsure: Remove unused inputs
Date: Sat, 24 Oct 2026 19:15:15 +0000
Message-ID: <578447.patch.c2c5860336b9@nixpkgs.nixlore.dev>
In-Reply-To: <578447@nixpkgs.nixlore.dev>
References: <578447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578447/commits/c2c5860336b9a018001927097912d02d174ca543
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unsure/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/un/unsure/package.nix b/pkgs/by-name/un/unsure/package.nix
index 8a2a8f28e6d7..d00370342f12 100644
--- a/pkgs/by-name/un/unsure/package.nix
+++ b/pkgs/by-name/un/unsure/package.nix
@@ -1,12 +1,7 @@
 {
   buildDartApplication,
-  dart,
   fetchFromGitHub,
   lib,
-  runCommand,
-  testers,
-  unsure,
-  writeText,
 }:
 
 buildDartApplication rec {

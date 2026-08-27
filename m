From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] f2: buildGo125Module -> buildGoModule
Date: Thu, 27 Aug 2026 19:19:14 +0000
Message-ID: <557134.patch.20538d492047@nixpkgs.nixlore.dev>
In-Reply-To: <557134@nixpkgs.nixlore.dev>
References: <557134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557134/commits/20538d49204793783649cd3d7d97ea339117b44e
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

f2 appears to build fine with this unpinned. originally pinned in
b03e0dd68164e86da75f095afb7cc91efebb4517.
---
 pkgs/by-name/f2/f2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/f2/f2/package.nix b/pkgs/by-name/f2/f2/package.nix
index 976f07a09dde..5cadfa2b003e 100644
--- a/pkgs/by-name/f2/f2/package.nix
+++ b/pkgs/by-name/f2/f2/package.nix
@@ -1,12 +1,12 @@
 {
   lib,
   fetchFromGitHub,
-  buildGo125Module,
+  buildGoModule,
   exiftool,
   nix-update-script,
 }:
 
-buildGo125Module (finalAttrs: {
+buildGoModule (finalAttrs: {
   pname = "f2";
   version = "2.2.2";
 

From: "Guanran Wang" <guanran928@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dopamine: 3.0.0-preview.40 -> 3.0.0
Date: Fri, 07 Nov 2025 03:51:15 +0000
Message-ID: <459353.patch.29757fe4ac3a@nixpkgs.nixlore.dev>
In-Reply-To: <459353@nixpkgs.nixlore.dev>
References: <459353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459353/commits/29757fe4ac3a469e61954f53308da03d542144ce
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/digimezzo/dopamine/compare/v3.0.0-preview.40...v3.0.0

Changelog: https://github.com/digimezzo/dopamine/blob/3.0.0/CHANGELOG.md
---
 pkgs/by-name/do/dopamine/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/dopamine/package.nix b/pkgs/by-name/do/dopamine/package.nix
index 181df75dfbb4..50a0011e28d2 100644
--- a/pkgs/by-name/do/dopamine/package.nix
+++ b/pkgs/by-name/do/dopamine/package.nix
@@ -6,11 +6,11 @@
 }:
 appimageTools.wrapType2 rec {
   pname = "dopamine";
-  version = "3.0.0-preview.40";
+  version = "3.0.0";
 
   src = fetchurl {
     url = "https://github.com/digimezzo/dopamine/releases/download/v${version}/Dopamine-${version}.AppImage";
-    hash = "sha256-Cd0qUNkUXup9l3/tzagswY/MUgx4cCnXcML7c5ZSo4k=";
+    hash = "sha256-kvXan5J+rxJ/ugcEz9xytq3eQG0saWrYZjF7O1d6rTA=";
   };
 
   extraInstallCommands =

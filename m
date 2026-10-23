From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nerva: 1.77.0 -> 1.81.0
Date: Fri, 23 Oct 2026 15:47:50 +0000
Message-ID: <577925.patch.08a64af06ce9@nixpkgs.nixlore.dev>
In-Reply-To: <577925@nixpkgs.nixlore.dev>
References: <577925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577925/commits/08a64af06ce91efbdc48dd5b345e8439087eb8ad
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/praetorian-inc/nerva/compare/v1.77.0...v1.81.0

Changelog: https://github.com/praetorian-inc/nerva/blob/v1.81.0/CHANGELOG.md
---
 pkgs/by-name/ne/nerva/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/nerva/package.nix b/pkgs/by-name/ne/nerva/package.nix
index bc03778991ae..a12c68233de8 100644
--- a/pkgs/by-name/ne/nerva/package.nix
+++ b/pkgs/by-name/ne/nerva/package.nix
@@ -6,13 +6,13 @@
 
 buildGo127Module (finalAttrs: {
   pname = "nerva";
-  version = "1.77.0";
+  version = "1.81.0";
 
   src = fetchFromGitHub {
     owner = "praetorian-inc";
     repo = "nerva";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-W/cjqBzptYHQBWI0S4aFZd+iAYuJ83Piq/S566bBAQM=";
+    hash = "sha256-oC60pkGqu75iBT5k6Mvv/fB4ZEg7n6+6JGW3s9ViVdU=";
   };
 
   vendorHash = "sha256-Fjxs+JKq9Lv9wBQEjvSlEw9cpgm/Ye1l4iqdjRa8+X8=";

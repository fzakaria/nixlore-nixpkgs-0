From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nerva: 1.84.3 -> 1.84.4
Date: Mon, 16 Nov 2026 01:37:44 +0000
Message-ID: <588842.patch.85f8cc438f96@nixpkgs.nixlore.dev>
In-Reply-To: <588842@nixpkgs.nixlore.dev>
References: <588842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588842/commits/85f8cc438f96a8c3f297d1b93451f7e28caea584
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/praetorian-inc/nerva/compare/v1.84.3...v1.84.4

Changelog: https://github.com/praetorian-inc/nerva/blob/v1.84.4/CHANGELOG.md
---
 pkgs/by-name/ne/nerva/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/nerva/package.nix b/pkgs/by-name/ne/nerva/package.nix
index 2f6804613d59..4f31225a5418 100644
--- a/pkgs/by-name/ne/nerva/package.nix
+++ b/pkgs/by-name/ne/nerva/package.nix
@@ -6,13 +6,13 @@
 
 buildGo127Module (finalAttrs: {
   pname = "nerva";
-  version = "1.84.3";
+  version = "1.84.4";
 
   src = fetchFromGitHub {
     owner = "praetorian-inc";
     repo = "nerva";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MagnplwJxi2qTDXAKXtvI/XLbWfQf2bZMeG64h/VYGs=";
+    hash = "sha256-wJVFCzwWZNk59YNb02iBnKq9dWYlDrMtrk6YrBxkzbw=";
   };
 
   vendorHash = "sha256-Fjxs+JKq9Lv9wBQEjvSlEw9cpgm/Ye1l4iqdjRa8+X8=";

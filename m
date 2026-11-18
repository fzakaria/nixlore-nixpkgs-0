From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nerva: 1.84.4 -> 1.84.5
Date: Wed, 18 Nov 2026 01:25:24 +0000
Message-ID: <589716.patch.87a610942e48@nixpkgs.nixlore.dev>
In-Reply-To: <589716@nixpkgs.nixlore.dev>
References: <589716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589716/commits/87a610942e48160042d67415ea85120efb49443f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/praetorian-inc/nerva/compare/v1.84.4...v1.84.5

Changelog: https://github.com/praetorian-inc/nerva/blob/v1.84.5/CHANGELOG.md
---
 pkgs/by-name/ne/nerva/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/nerva/package.nix b/pkgs/by-name/ne/nerva/package.nix
index 4f31225a5418..e4cc8d716026 100644
--- a/pkgs/by-name/ne/nerva/package.nix
+++ b/pkgs/by-name/ne/nerva/package.nix
@@ -6,13 +6,13 @@
 
 buildGo127Module (finalAttrs: {
   pname = "nerva";
-  version = "1.84.4";
+  version = "1.84.5";
 
   src = fetchFromGitHub {
     owner = "praetorian-inc";
     repo = "nerva";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wJVFCzwWZNk59YNb02iBnKq9dWYlDrMtrk6YrBxkzbw=";
+    hash = "sha256-/LKkJlsHQCi67uieWO8ikm03JVQ86SXnwouFXOM8Xcg=";
   };
 
   vendorHash = "sha256-Fjxs+JKq9Lv9wBQEjvSlEw9cpgm/Ye1l4iqdjRa8+X8=";

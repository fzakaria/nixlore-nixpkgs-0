From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nerva: 1.84.5 -> 1.84.6
Date: Sat, 21 Nov 2026 17:55:46 +0000
Message-ID: <591391.patch.9f3a5bcc1315@nixpkgs.nixlore.dev>
In-Reply-To: <591391@nixpkgs.nixlore.dev>
References: <591391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591391/commits/9f3a5bcc131591e826bc4f776c41d4680a312ced
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/praetorian-inc/nerva/compare/v1.84.5...v1.84.6

Changelog: https://github.com/praetorian-inc/nerva/blob/v1.84.6/CHANGELOG.md
---
 pkgs/by-name/ne/nerva/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/nerva/package.nix b/pkgs/by-name/ne/nerva/package.nix
index e4cc8d716026..e7b86c2fabb1 100644
--- a/pkgs/by-name/ne/nerva/package.nix
+++ b/pkgs/by-name/ne/nerva/package.nix
@@ -6,13 +6,13 @@
 
 buildGo127Module (finalAttrs: {
   pname = "nerva";
-  version = "1.84.5";
+  version = "1.84.6";
 
   src = fetchFromGitHub {
     owner = "praetorian-inc";
     repo = "nerva";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/LKkJlsHQCi67uieWO8ikm03JVQ86SXnwouFXOM8Xcg=";
+    hash = "sha256-IzxYEqdIraQfKhjWZBEcs9NOKiXqk3Sd8hYIxs9abIQ=";
   };
 
   vendorHash = "sha256-Fjxs+JKq9Lv9wBQEjvSlEw9cpgm/Ye1l4iqdjRa8+X8=";

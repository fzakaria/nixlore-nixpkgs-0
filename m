From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] augustus-go: 0.14.35 -> 0.14.37
Date: Sat, 14 Nov 2026 15:09:28 +0000
Message-ID: <588227.patch.f220c090faba@nixpkgs.nixlore.dev>
In-Reply-To: <588227@nixpkgs.nixlore.dev>
References: <588227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588227/commits/f220c090fabad067bbb06a080739a2459ccc0de6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/praetorian-inc/augustus/compare/v0.14.35...v0.14.37

Changelog: https://github.com/praetorian-inc/augustus/blob/refs/tags/v0.14.37/CHANGELOG.md
---
 pkgs/by-name/au/augustus-go/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/au/augustus-go/package.nix b/pkgs/by-name/au/augustus-go/package.nix
index c97464d94a53..c6f5736136d1 100644
--- a/pkgs/by-name/au/augustus-go/package.nix
+++ b/pkgs/by-name/au/augustus-go/package.nix
@@ -7,13 +7,13 @@
 
 buildGo127Module (finalAttrs: {
   pname = "augustus-go";
-  version = "0.14.35";
+  version = "0.14.37";
 
   src = fetchFromGitHub {
     owner = "praetorian-inc";
     repo = "augustus";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-inwA0SnaWAD/0Q+hVDizX1jwA7+mp3J2XjsgIYlR1J0=";
+    hash = "sha256-Q9z/pXT3SktdcAkcmDAL4mc8yyX0bLKfMUIV9gXlfcs=";
   };
 
   vendorHash = "sha256-QjO2nzqmE+P20kRea+mHEHTtt6anRdAo8R4go6Kawfc=";

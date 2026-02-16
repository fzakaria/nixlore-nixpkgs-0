From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pretix: 2026.1.0 -> 2026.1.1
Date: Mon, 16 Feb 2026 10:47:48 +0000
Message-ID: <490994.patch.7b276c08d019@nixpkgs.nixlore.dev>
In-Reply-To: <490994@nixpkgs.nixlore.dev>
References: <490994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490994/commits/7b276c08d0197205b6ce6b9d00eb4c6f0a9c8a1d
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://pretix.eu/about/en/blog/20260216-release-2026-1-1/

Diff: https://github.com/pretix/pretix/compare/v2026.1.0...v2026.1.1
Fixes: CVE-2026-2415
---
 pkgs/by-name/pr/pretix/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/pretix/package.nix b/pkgs/by-name/pr/pretix/package.nix
index 38c172057e2a..9f8221217fd4 100644
--- a/pkgs/by-name/pr/pretix/package.nix
+++ b/pkgs/by-name/pr/pretix/package.nix
@@ -43,13 +43,13 @@ let
   };
 
   pname = "pretix";
-  version = "2026.1.0";
+  version = "2026.1.1";
 
   src = fetchFromGitHub {
     owner = "pretix";
     repo = "pretix";
     tag = "v${version}";
-    hash = "sha256-XS4Kqgvg3Bu5S3gFJ4fvvezCtQEA26jUa+8pSx2saNw=";
+    hash = "sha256-iH8S7+2SMw4LJjHjJvHAQgNSWU/zuk0nOUY/YI96T3E=";
   };
 
   npmDeps = buildNpmPackage {

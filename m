From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] runmd: 1.4.1 -> 2.0.0
Date: Sat, 25 Apr 2026 19:03:03 +0000
Message-ID: <513430.patch.dc9ec41585b9@nixpkgs.nixlore.dev>
In-Reply-To: <513430@nixpkgs.nixlore.dev>
References: <513430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513430/commits/dc9ec41585b93ace3a35e90d4d30067db1b0d2a5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/runmd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/runmd/package.nix b/pkgs/by-name/ru/runmd/package.nix
index bedc80b5bf07..6e32cfd1fbb0 100644
--- a/pkgs/by-name/ru/runmd/package.nix
+++ b/pkgs/by-name/ru/runmd/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "runmd";
-  version = "1.4.1";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "broofa";
     repo = "runmd";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NaHBoRp6VuQwobpew7b1us8t2vbVPR4OLe3p3suykOw=";
+    hash = "sha256-CPWY3GFRWlFtDtsZl77qOTuGDyokjkbG5q3jtyxPmDQ=";
   };
 
-  npmDepsHash = "sha256-0djcoEq1O6zubD8OTFNE0BrOebSiw4JAXxa6flbHLb0=";
+  npmDepsHash = "sha256-+JXM5vWaobLNZf/MJCsPcR0xmCGfPdJ56HH0Qan+KEQ=";
 
   dontNpmBuild = true;
 

From: =?utf-8?q?Th=C3=A9o_Bori?= <theobori@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] megabasterd: 8.60 -> 8.61
Date: Sun, 27 Sep 2026 13:04:09 +0000
Message-ID: <567483.patch.e8be0fd75441@nixpkgs.nixlore.dev>
In-Reply-To: <567483@nixpkgs.nixlore.dev>
References: <567483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567483/commits/e8be0fd75441a8a76c8a3b55a73c291f55bd7a4e
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/megabasterd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/megabasterd/package.nix b/pkgs/by-name/me/megabasterd/package.nix
index f655866bd680..02c495b9b3e4 100644
--- a/pkgs/by-name/me/megabasterd/package.nix
+++ b/pkgs/by-name/me/megabasterd/package.nix
@@ -7,13 +7,13 @@
 }:
 maven.buildMavenPackage (finalAttrs: {
   pname = "megabasterd";
-  version = "8.60";
+  version = "8.61";
 
   src = fetchFromGitHub {
     owner = "tonikelope";
     repo = "megabasterd";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bSN7kNNqgWuEStXmGcz/IlKnkuE7VDZOIjAY0fVUGVQ=";
+    hash = "sha256-H3nW+phtT30nhKIBxlS3CAqVxFIWcBvStbNlnobWEiQ=";
   };
 
   mvnHash = "sha256-JZ8INISDHPVhxylKwQc2DybPqxfwcGpkWxDhq8Fpqt8=";

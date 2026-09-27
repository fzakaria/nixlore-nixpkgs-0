From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nimble: 0.24.1 -> 0.26.0
Date: Sun, 27 Sep 2026 09:52:22 +0000
Message-ID: <567413.patch.aefa1b8fdc34@nixpkgs.nixlore.dev>
In-Reply-To: <567413@nixpkgs.nixlore.dev>
References: <567413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567413/commits/aefa1b8fdc34039631d5b2af8080a8dff10aa815
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nimble/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nimble/package.nix b/pkgs/by-name/ni/nimble/package.nix
index ed64b60dbc50..2f8452431d54 100644
--- a/pkgs/by-name/ni/nimble/package.nix
+++ b/pkgs/by-name/ni/nimble/package.nix
@@ -12,13 +12,13 @@
 buildNimPackage (finalAttrs: {
 
   pname = "nimble";
-  version = "0.24.1";
+  version = "0.26.0";
 
   src = fetchFromGitHub {
     owner = "nim-lang";
     repo = "nimble";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-39d9EsS0opz6vQzSE91gBRQbaTPeebVQLf/QdJoaD8o=";
+    hash = "sha256-Jeo29dR/sTzdMzPrO1sGzo5zf0FMul5MhukW9xeKqEg=";
     fetchSubmodules = true;
   };
 

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coc-lists: 1.5.4 -> 1.5.9
Date: Sat, 22 Aug 2026 01:37:28 +0000
Message-ID: <555272.patch.d25c65ac1f6d@nixpkgs.nixlore.dev>
In-Reply-To: <555272@nixpkgs.nixlore.dev>
References: <555272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555272/commits/d25c65ac1f6d9a6261b712a744b7fe7546c2fba5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coc-lists/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/coc-lists/package.nix b/pkgs/by-name/co/coc-lists/package.nix
index b5fa23812c58..b5cf90acba20 100644
--- a/pkgs/by-name/co/coc-lists/package.nix
+++ b/pkgs/by-name/co/coc-lists/package.nix
@@ -7,16 +7,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "coc-lists";
-  version = "1.5.4";
+  version = "1.5.9";
 
   src = fetchFromGitHub {
     owner = "neoclide";
     repo = "coc-lists";
     tag = finalAttrs.version;
-    hash = "sha256-jt7JnGRXGgG+tbk0GySZeVAlOeTL/pX6+6WK3Qv6mYg=";
+    hash = "sha256-SBqSBmAwklItqpNKjX3KaKlk1ve+siFfbtzeuCqiMxI=";
   };
 
-  npmDepsHash = "sha256-9GndvIt7kQwT/wcS0qmeB0aIRNI/8UoW5b1JfoVAfn0=";
+  npmDepsHash = "sha256-c0sFu6eLrxTWq6iIWOke3jVjvntKkB3BjIZ9vpwz6eI=";
 
   npmBuildScript = "prepare";
 

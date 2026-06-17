From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] navidrome: 0.61.2 -> 0.62.0
Date: Wed, 17 Jun 2026 22:52:24 +0000
Message-ID: <532806.patch.edd795658e9c@nixpkgs.nixlore.dev>
In-Reply-To: <532806@nixpkgs.nixlore.dev>
References: <532806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532806/commits/edd795658e9c77c022a0f9aeb4f1f60c8c6ed638
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/navidrome/navidrome/releases/tag/v0.62.0
(cherry picked from commit b1659c01d5d3f375f2e7c2a1e00f54892eaa12a9)
---
 pkgs/by-name/na/navidrome/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/na/navidrome/package.nix b/pkgs/by-name/na/navidrome/package.nix
index 034239e25f58..68a17f6f4776 100644
--- a/pkgs/by-name/na/navidrome/package.nix
+++ b/pkgs/by-name/na/navidrome/package.nix
@@ -21,16 +21,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "navidrome";
-  version = "0.61.2";
+  version = "0.62.0";
 
   src = fetchFromGitHub {
     owner = "navidrome";
     repo = "navidrome";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-epSgGiDdfNRUaQtWoOd4ADKtF7Ptt3p9UOqsWBzZg7I=";
+    hash = "sha256-pLhb2x3dGLsCk405rBVdMwazhf0EQd72VLKtlzGoJDA=";
   };
 
-  vendorHash = "sha256-RmmZudmWBxiw+c9g8KFEX+ALFD0xP/SBsYc6b6RWWO8=";
+  vendorHash = "sha256-3ciCzFhJi4YTIjGbPJ2UP8mPzQe3vBgZ+Pc7Nto1LEw=";
 
   npmRoot = "ui";
 

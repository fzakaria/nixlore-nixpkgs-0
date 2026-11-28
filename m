From: "samir" <samirbgno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] daikhan: 0.1-alpha7 -> 0.1-alpha8
Date: Sat, 28 Nov 2026 22:08:59 +0000
Message-ID: <594742.patch.183751e73b6f@nixpkgs.nixlore.dev>
In-Reply-To: <594742@nixpkgs.nixlore.dev>
References: <594742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594742/commits/183751e73b6f253f859a3d91ec664e4254422e51
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://gitlab.com/daikhan/daikhan/-/blob/0.1-alpha8/NEWS
---
 pkgs/by-name/da/daikhan/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/da/daikhan/package.nix b/pkgs/by-name/da/daikhan/package.nix
index 25bed309522d..6ad7ae038114 100644
--- a/pkgs/by-name/da/daikhan/package.nix
+++ b/pkgs/by-name/da/daikhan/package.nix
@@ -20,13 +20,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "daikhan";
-  version = "0.1-alpha7";
+  version = "0.1-alpha8";
 
   src = fetchFromGitLab {
     owner = "daikhan";
     repo = "daikhan";
     tag = finalAttrs.version;
-    hash = "sha256-6Y2+4WUrbtzHin0UhTy6Iw4J7eY1glZU9CCv2mv10gI=";
+    hash = "sha256-mLNuGaN/ESWcIWI5csevek5aoDB6kbw57lOysfuCx80=";
   };
 
   postPatch = ''

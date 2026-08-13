From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coc-snippets: 3.4.7 -> 3.4.10
Date: Thu, 13 Aug 2026 01:49:57 +0000
Message-ID: <552090.patch.685cae24da49@nixpkgs.nixlore.dev>
In-Reply-To: <552090@nixpkgs.nixlore.dev>
References: <552090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552090/commits/685cae24da49ff4f2a6e11da1fa3db9353d34cd9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coc-snippets/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/coc-snippets/package.nix b/pkgs/by-name/co/coc-snippets/package.nix
index 96e208a1bb7e..3abff7686c1c 100644
--- a/pkgs/by-name/co/coc-snippets/package.nix
+++ b/pkgs/by-name/co/coc-snippets/package.nix
@@ -7,16 +7,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "coc-snippets";
-  version = "3.4.7";
+  version = "3.4.10";
 
   src = fetchFromGitHub {
     owner = "neoclide";
     repo = "coc-snippets";
     tag = finalAttrs.version;
-    hash = "sha256-xaExEsNy6uuYUTeyXaon4DAoRIF6OpIZis59oetR36c=";
+    hash = "sha256-MbjEp8tn3/45KhID7XvMcIBAXY2bgazu4JQirWcxkz4=";
   };
 
-  npmDepsHash = "sha256-tRyFtfL3Jc+uajELVdJoDteY3lnq0Bx8UQTaz2HtbW0=";
+  npmDepsHash = "sha256-FOFCdlgW0Z34ixVCFbSJcl6dcPaGKiDpMmwF+M09hFU=";
 
   npmBuildScript = "prepare";
 

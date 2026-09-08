From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proot: 5.4.0 -> 5.5.0
Date: Tue, 08 Sep 2026 19:32:04 +0000
Message-ID: <561393.patch.d58e8666535b@nixpkgs.nixlore.dev>
In-Reply-To: <561393@nixpkgs.nixlore.dev>
References: <561393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561393/commits/d58e8666535bc16e11f2df592bca70d8082b3202
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proot/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/proot/package.nix b/pkgs/by-name/pr/proot/package.nix
index a0666e33a706..a13334e2b935 100644
--- a/pkgs/by-name/pr/proot/package.nix
+++ b/pkgs/by-name/pr/proot/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "proot";
-  version = "5.4.0";
+  version = "5.5.0";
 
   src = fetchFromGitHub {
     repo = "proot";
     owner = "proot-me";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-Z9Y7ccWp5KEVuo9xfHcgo58XqYVdFo7ck1jH7cnT2KA=";
+    sha256 = "sha256-cCsCr6jpvAIYWlxIC2H6nhI5FFI3ApetD/yAaJbDO28=";
   };
 
   postPatch = ''

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ytdl-sub: 2026.07.17.post1 -> 2026.08.26.post1
Date: Tue, 01 Sep 2026 07:56:22 +0000
Message-ID: <558709.patch.d82575184fe3@nixpkgs.nixlore.dev>
In-Reply-To: <558709@nixpkgs.nixlore.dev>
References: <558709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558709/commits/d82575184fe3e963c8cc744159e25212466f8c44
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yt/ytdl-sub/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/yt/ytdl-sub/package.nix b/pkgs/by-name/yt/ytdl-sub/package.nix
index 81f0d5a41cdb..aa0a280ea8c6 100644
--- a/pkgs/by-name/yt/ytdl-sub/package.nix
+++ b/pkgs/by-name/yt/ytdl-sub/package.nix
@@ -9,14 +9,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "ytdl-sub";
-  version = "2026.07.17.post1";
+  version = "2026.08.26.post1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jmbannon";
     repo = "ytdl-sub";
     tag = finalAttrs.version;
-    hash = "sha256-ypbGp0R8ExUXzxwPesQ+jYyVbBGeP79VLt4Xd9hTggA=";
+    hash = "sha256-5G6t78BTm1qT69PpDEH4rs+gABBWycI4MXlZBrZk7vY=";
   };
 
   postPatch = ''

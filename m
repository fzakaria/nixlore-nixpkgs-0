From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] janet: 1.41.2 -> 1.43.1
Date: Wed, 09 Sep 2026 23:05:13 +0000
Message-ID: <561753.patch.dfd14e0d46ce@nixpkgs.nixlore.dev>
In-Reply-To: <561753@nixpkgs.nixlore.dev>
References: <561753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561753/commits/dfd14e0d46cebf369a32ec43e56fdf7d15e8ef53
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/janet/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ja/janet/package.nix b/pkgs/by-name/ja/janet/package.nix
index 7426b92f3151..8fe43b5e6eec 100644
--- a/pkgs/by-name/ja/janet/package.nix
+++ b/pkgs/by-name/ja/janet/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "janet";
-  version = "1.41.2";
+  version = "1.43.1";
 
   src = fetchFromGitHub {
     owner = "janet-lang";
     repo = "janet";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-sNRhcGG8JysmPHHXeRkYCt7qA75U6flptUEWWun+rDs=";
+    hash = "sha256-SyQ+czEr9iA01LJlg4j0/9JmWbibFau9O0naXMIXvKU=";
   };
 
   postPatch = ''

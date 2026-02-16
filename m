From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grml-zsh-config: 0.19.26 -> 0.20.1
Date: Mon, 16 Feb 2026 12:41:27 +0000
Message-ID: <491024.patch.0bd6648210d5@nixpkgs.nixlore.dev>
In-Reply-To: <491024@nixpkgs.nixlore.dev>
References: <491024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491024/commits/0bd6648210d5b02347331e49dbaf4f729d0e183a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grml-zsh-config/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/grml-zsh-config/package.nix b/pkgs/by-name/gr/grml-zsh-config/package.nix
index 3a5c04f1e085..92dbdec97673 100644
--- a/pkgs/by-name/gr/grml-zsh-config/package.nix
+++ b/pkgs/by-name/gr/grml-zsh-config/package.nix
@@ -7,13 +7,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "grml-zsh-config";
-  version = "0.19.26";
+  version = "0.20.1";
 
   src = fetchFromGitHub {
     owner = "grml";
     repo = "grml-etc-core";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-WZ3eyX9ijsU221I4hEhWUtFmtBQ9jm1QvQZh20gcR/s=";
+    sha256 = "sha256-BuKAVdJ0N8Gzr8vdIyDfki/y82VNYO6/pw/kyYs1of4=";
   };
 
   strictDeps = true;

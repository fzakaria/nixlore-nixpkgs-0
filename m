From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] corectrl: 1.5.2 -> 1.5.3
Date: Tue, 01 Dec 2026 08:59:25 +0000
Message-ID: <596022.patch.0b92f898805e@nixpkgs.nixlore.dev>
In-Reply-To: <596022@nixpkgs.nixlore.dev>
References: <596022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596022/commits/0b92f898805e9c053da268a56761b7edfc8e33ff
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/corectrl/corectrl/-/compare/v1.5.2...v1.5.3
---
 pkgs/by-name/co/corectrl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/corectrl/package.nix b/pkgs/by-name/co/corectrl/package.nix
index 47f1de296664..912cddfcc5ca 100644
--- a/pkgs/by-name/co/corectrl/package.nix
+++ b/pkgs/by-name/co/corectrl/package.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "corectrl";
-  version = "1.5.2";
+  version = "1.5.3";
 
   src = fetchFromGitLab {
     owner = "corectrl";
     repo = "corectrl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qZIHFSWxxmXCr5tyhEVaAfn25WyMVki2E0VgzOE8O3w=";
+    hash = "sha256-+ccZBH6WfBh6OUyuq4gLB+EiDkdVd/wFbCtCnH3EWOI=";
   };
 
   nativeBuildInputs = [

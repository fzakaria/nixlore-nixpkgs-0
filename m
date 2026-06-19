From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkl-lsp: 0.6.0 -> 0.7.1
Date: Fri, 19 Jun 2026 09:33:39 +0000
Message-ID: <533244.patch.7484b7fd3b6c@nixpkgs.nixlore.dev>
In-Reply-To: <533244@nixpkgs.nixlore.dev>
References: <533244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533244/commits/7484b7fd3b6c3aa4b985c147513ee6dd0008cf1f
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pk/pkl-lsp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pk/pkl-lsp/package.nix b/pkgs/by-name/pk/pkl-lsp/package.nix
index 30baa5d1030e..3fdd0772caa3 100644
--- a/pkgs/by-name/pk/pkl-lsp/package.nix
+++ b/pkgs/by-name/pk/pkl-lsp/package.nix
@@ -17,13 +17,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "pkl-lsp";
-  version = "0.6.0";
+  version = "0.7.1";
 
   src = fetchFromGitHub {
     owner = "apple";
     repo = "pkl-lsp";
     tag = finalAttrs.version;
-    hash = "sha256-V6MrDpdh4jnSiXWD0UbF/XXpLa95smCbdj9/jT0Xb3w=";
+    hash = "sha256-XFZ4w67ackToWFjL9g0FEltJogeR1qhHFhlsWRbykYU=";
     leaveDotGit = true;
     postFetch = ''
       pushd $out

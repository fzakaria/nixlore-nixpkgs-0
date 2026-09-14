From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] git-fast-export: fix pname
Date: Mon, 14 Sep 2026 09:29:19 +0000
Message-ID: <563146.patch.31241d8bcf57@nixpkgs.nixlore.dev>
In-Reply-To: <563146@nixpkgs.nixlore.dev>
References: <563146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563146/commits/31241d8bcf572045e08d1ba4fd205a45f22e41ba
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-fast-export/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/git-fast-export/package.nix b/pkgs/by-name/gi/git-fast-export/package.nix
index 52e3ba6cf3fe..148979231af0 100644
--- a/pkgs/by-name/gi/git-fast-export/package.nix
+++ b/pkgs/by-name/gi/git-fast-export/package.nix
@@ -10,13 +10,13 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  pname = "fast-export";
+  pname = "git-fast-export";
   version = "260405";
 
   src = fetchFromGitHub {
     owner = "frej";
     repo = "fast-export";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-8bZXTW0dKdkd49KGUyHl+cdmYqUtppzkwV1cLJsUzWE=";
   };
 

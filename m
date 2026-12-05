From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oh-my-zsh: 2026-11-25 -> 2026-12-04
Date: Sat, 05 Dec 2026 16:12:28 +0000
Message-ID: <597995.patch.8bf90eaa286c@nixpkgs.nixlore.dev>
In-Reply-To: <597995@nixpkgs.nixlore.dev>
References: <597995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597995/commits/8bf90eaa286c698c679b7224d84cd103108f901c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oh/oh-my-zsh/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/oh/oh-my-zsh/package.nix b/pkgs/by-name/oh/oh-my-zsh/package.nix
index 349763928a78..266e06e09152 100644
--- a/pkgs/by-name/oh/oh-my-zsh/package.nix
+++ b/pkgs/by-name/oh/oh-my-zsh/package.nix
@@ -19,14 +19,14 @@
 }:
 
 stdenv.mkDerivation rec {
-  version = "2026-11-25";
+  version = "2026-12-04";
   pname = "oh-my-zsh";
 
   src = fetchFromGitHub {
     owner = "ohmyzsh";
     repo = "ohmyzsh";
-    rev = "1eebae3a3f2071b1502211547791e23495bbfb42";
-    sha256 = "sha256-E8017r6NNnSCQPYz6Fez7YxOm7ewODKFnVC/KJbTN0c=";
+    rev = "2dee1cb94f5221de0bc13f4f3fa3680d58207f9e";
+    sha256 = "sha256-y5I3Ejb2hB9rrMzGzZWi2krAEY4DsTMCaO24YZwYfpY=";
   };
 
   strictDeps = true;

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oh-my-zsh: 2026-11-02 -> 2026-11-25
Date: Fri, 13 Nov 2026 12:07:41 +0000
Message-ID: <587637.patch.fcc74a8a5b8d@nixpkgs.nixlore.dev>
In-Reply-To: <587637@nixpkgs.nixlore.dev>
References: <587637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587637/commits/fcc74a8a5b8d0fb45d8796c4422b8a111d87c395
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oh/oh-my-zsh/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/oh/oh-my-zsh/package.nix b/pkgs/by-name/oh/oh-my-zsh/package.nix
index 259211525c66..2997bccf7bd4 100644
--- a/pkgs/by-name/oh/oh-my-zsh/package.nix
+++ b/pkgs/by-name/oh/oh-my-zsh/package.nix
@@ -19,14 +19,14 @@
 }:
 
 stdenv.mkDerivation rec {
-  version = "2026-11-02";
+  version = "2026-11-25";
   pname = "oh-my-zsh";
 
   src = fetchFromGitHub {
     owner = "ohmyzsh";
     repo = "ohmyzsh";
-    rev = "b509b1c6ed0c1ba37de12cbd37f30b2b2f61193a";
-    sha256 = "sha256-4ZdYF1sjBo5OQJoPGx7E2O2+lCkAw5TN+8/cYjkjTQY=";
+    rev = "1eebae3a3f2071b1502211547791e23495bbfb42";
+    sha256 = "sha256-E8017r6NNnSCQPYz6Fez7YxOm7ewODKFnVC/KJbTN0c=";
   };
 
   strictDeps = true;

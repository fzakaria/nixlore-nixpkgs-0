From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsh-prezto: 0-unstable-2025-01-10 -> 0-unstable-2025-07-30
Date: Mon, 04 Aug 2025 19:58:48 +0000
Message-ID: <431009.patch.24b9d6ddcbed@nixpkgs.nixlore.dev>
In-Reply-To: <431009@nixpkgs.nixlore.dev>
References: <431009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431009/commits/24b9d6ddcbed94e4cf026932ac6ebb1b833fa072
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsh-prezto/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/zs/zsh-prezto/package.nix b/pkgs/by-name/zs/zsh-prezto/package.nix
index 24cee8ebfe7c..c8ab38043976 100644
--- a/pkgs/by-name/zs/zsh-prezto/package.nix
+++ b/pkgs/by-name/zs/zsh-prezto/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation {
   pname = "zsh-prezto";
-  version = "0-unstable-2025-01-10";
+  version = "0-unstable-2025-07-30";
 
   src = fetchFromGitHub {
     owner = "sorin-ionescu";
     repo = "prezto";
-    rev = "6e564503f1c5e6ddba2bcf5d9065e5872ca207d2";
-    sha256 = "hYuYjSQtt00pU3eqrzN8Crk40NEtCCj1G6XUL89F4xU=";
+    rev = "af383940911fc3192beb6e0fd2566c52bd1ea9ba";
+    sha256 = "UWDOT6ezJ1LepULU2fqDru/sFcuUh41eP3C9ay8x888=";
     fetchSubmodules = true;
   };
 

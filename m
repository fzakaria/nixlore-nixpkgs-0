From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] primecount: 8.5 -> 9.1
Date: Fri, 17 Jul 2026 18:19:05 +0000
Message-ID: <543014.patch.b79bc2fb34bd@nixpkgs.nixlore.dev>
In-Reply-To: <543014@nixpkgs.nixlore.dev>
References: <543014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543014/commits/b79bc2fb34bdde9ad4bdab22569c5e456203346d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/primecount/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/primecount/package.nix b/pkgs/by-name/pr/primecount/package.nix
index b567a09eecaf..8b81aeb23f08 100644
--- a/pkgs/by-name/pr/primecount/package.nix
+++ b/pkgs/by-name/pr/primecount/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "primecount";
-  version = "8.5";
+  version = "9.1";
 
   src = fetchFromGitHub {
     owner = "kimwalisch";
     repo = "primecount";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-o+oMC5Lnh1eCHj2gT0njyf6GNO1MfxjTrACQNePCjJ0=";
+    hash = "sha256-11Np+TY5Kgx7p/FDPTSSpHzWC1AZm8xxYtogzDq4X7c=";
   };
 
   outputs = [

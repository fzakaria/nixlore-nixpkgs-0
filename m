From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eltclsh: 1.19 -> 1.20
Date: Thu, 31 Jul 2025 00:41:40 +0000
Message-ID: <429718.patch.89d03155d56d@nixpkgs.nixlore.dev>
In-Reply-To: <429718@nixpkgs.nixlore.dev>
References: <429718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429718/commits/89d03155d56d4c200cf6b04aaa1c899e7de36c47
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/eltclsh/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/el/eltclsh/package.nix b/pkgs/by-name/el/eltclsh/package.nix
index 9753cd720034..f876425f1286 100644
--- a/pkgs/by-name/el/eltclsh/package.nix
+++ b/pkgs/by-name/el/eltclsh/package.nix
@@ -11,12 +11,12 @@
 
 tcl.mkTclDerivation rec {
   pname = "eltclsh";
-  version = "1.19";
+  version = "1.20";
 
   src = fetchgit {
     url = "https://git.openrobots.org/robots/eltclsh.git";
     rev = "eltclsh-${version}";
-    hash = "sha256-YcJRaNct/cLNsjWk+NLzGiDYOG0jNgKudBczKckQU14=";
+    hash = "sha256-kNUT190DkY+NNUmBwHfSxgBLbSyc0MutVDLsRh7kFDE=";
   };
 
   nativeBuildInputs = [

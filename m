From: "Bruno Bzeznik" <Bruno.Bzeznik@univ-grenoble-alpes.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] taktuk: 3.7.7 -> 3.7.8
Date: Mon, 28 Sep 2026 07:54:33 +0000
Message-ID: <567768.patch.425df9c55d19@nixpkgs.nixlore.dev>
In-Reply-To: <567768@nixpkgs.nixlore.dev>
References: <567768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567768/commits/425df9c55d198de12e26f15154c047dcbfbaafc4
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/taktuk/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ta/taktuk/package.nix b/pkgs/by-name/ta/taktuk/package.nix
index 32cd20582323..fed12ef9775e 100644
--- a/pkgs/by-name/ta/taktuk/package.nix
+++ b/pkgs/by-name/ta/taktuk/package.nix
@@ -8,7 +8,7 @@
 }:
 
 stdenv.mkDerivation {
-  version = "3.7.7";
+  version = "3.7.8";
   pname = "taktuk";
 
   nativeBuildInputs = [
@@ -22,8 +22,8 @@ stdenv.mkDerivation {
     domain = "gitlab.inria.fr";
     owner = "taktuk";
     repo = "taktuk";
-    rev = "dcd763e389a414f540b43674cbc63752176f1ce3"; # does not tag releases
-    hash = "sha256-CerOBn1VDiKFLaW2WXv6wLxfcqy1H3dlF70lrequbog=";
+    rev = "e7126aeaa310d89c05dbe0629be422ee3eeb1c76"; # does not tag releases
+    hash = "sha256-/Xr2Jl3WbL68ZunBpko7jLbgAbDkERnrtuJnS0m59qY=";
   };
 
   preBuild = ''

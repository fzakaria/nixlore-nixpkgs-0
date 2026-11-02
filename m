From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inih: 62 -> 63
Date: Mon, 02 Nov 2026 00:30:18 +0000
Message-ID: <582024.patch.d5006ec7aead@nixpkgs.nixlore.dev>
In-Reply-To: <582024@nixpkgs.nixlore.dev>
References: <582024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582024/commits/d5006ec7aead5175ae1bc10f121e78a1a72e7c30
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inih/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/inih/package.nix b/pkgs/by-name/in/inih/package.nix
index 63ea1f9c9816..78585bc99826 100644
--- a/pkgs/by-name/in/inih/package.nix
+++ b/pkgs/by-name/in/inih/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "inih";
-  version = "62";
+  version = "63";
 
   src = fetchFromGitHub {
     owner = "benhoyt";
     repo = "inih";
     rev = "r${finalAttrs.version}";
-    hash = "sha256-jnMGOncnH+ffgtyNzA8tZPtxPCR/yq9jmPsJZE4BhXo=";
+    hash = "sha256-HiVkrWzCzthwNNTxPVJnlcQ+o+gQW2sIRitZGJvWVmU=";
   };
 
   nativeBuildInputs = [

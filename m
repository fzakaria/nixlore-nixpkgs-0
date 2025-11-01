From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] karing: 1.2.5.880 -> 1.2.5.881
Date: Sat, 01 Nov 2025 12:38:21 +0000
Message-ID: <457534.patch.7ad131bda58f@nixpkgs.nixlore.dev>
In-Reply-To: <457534@nixpkgs.nixlore.dev>
References: <457534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457534/commits/7ad131bda58f608c10a6077dbcd2e2b2086ff128
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/karing/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ka/karing/package.nix b/pkgs/by-name/ka/karing/package.nix
index 1033c35d0d62..442bb3f6dbd7 100644
--- a/pkgs/by-name/ka/karing/package.nix
+++ b/pkgs/by-name/ka/karing/package.nix
@@ -24,11 +24,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "karing";
-  version = "1.2.5.880";
+  version = "1.2.5.881";
 
   src = fetchurl {
     url = "https://github.com/KaringX/karing/releases/download/v${finalAttrs.version}/karing_${finalAttrs.version}_linux_amd64.deb";
-    hash = "sha256-hnKnp2VIC9GxyoLxPC0xxbnhvhS68OUgKAGr3z0UbFU=";
+    hash = "sha256-gkuKdOq07C7xd8xNoXWlcqaZ7xe9VmjU8e43Hg1yN7w=";
   };
 
   nativeBuildInputs = [

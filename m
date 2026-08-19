From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vk-bootstrap: 1.4.350 -> 1.4.363
Date: Wed, 19 Aug 2026 00:32:29 +0000
Message-ID: <554128.patch.7e7f3d825752@nixpkgs.nixlore.dev>
In-Reply-To: <554128@nixpkgs.nixlore.dev>
References: <554128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554128/commits/7e7f3d825752b436d1cde713af2e55e3bbd88f5d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vk/vk-bootstrap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vk/vk-bootstrap/package.nix b/pkgs/by-name/vk/vk-bootstrap/package.nix
index c888844f021e..2103b5a67c3f 100644
--- a/pkgs/by-name/vk/vk-bootstrap/package.nix
+++ b/pkgs/by-name/vk/vk-bootstrap/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vk-bootstrap";
-  version = "1.4.350";
+  version = "1.4.363";
 
   src = fetchFromGitHub {
     owner = "charles-lunarg";
     repo = "vk-bootstrap";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-HAoEsWwc12lcpEl5gNz4EN0cvjZcg5jsnEBodiDj+1c=";
+    hash = "sha256-QFlDUkg/fi+ovqrQB+g6uFPldGsYbe1Rc8rNpDCgl6s=";
   };
 
   patches = [

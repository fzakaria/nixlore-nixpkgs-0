From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cni-plugin-flannel: 1.9.1-flannel3 -> 1.10.0-flannel1
Date: Thu, 19 Nov 2026 23:42:06 +0000
Message-ID: <590666.patch.27fb4eea015f@nixpkgs.nixlore.dev>
In-Reply-To: <590666@nixpkgs.nixlore.dev>
References: <590666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590666/commits/27fb4eea015fecd6e89ce4354de15f4a3c9965ca
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cn/cni-plugin-flannel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cn/cni-plugin-flannel/package.nix b/pkgs/by-name/cn/cni-plugin-flannel/package.nix
index 9c74151fe1c8..8fc1f60eb368 100644
--- a/pkgs/by-name/cn/cni-plugin-flannel/package.nix
+++ b/pkgs/by-name/cn/cni-plugin-flannel/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "cni-plugin-flannel";
-  version = "1.9.1-flannel3";
+  version = "1.10.0-flannel1";
 
   src = fetchFromGitHub {
     owner = "flannel-io";
     repo = "cni-plugin";
     rev = "v${version}";
-    sha256 = "sha256-lYn9qDmUn8g3nnD4wQqyzKjd/lPXqoER5nZuY0sVK0s=";
+    sha256 = "sha256-4grkDKK1hCogP9iuNXBIIoQ8PxQWhEv4vUlezTfUBak=";
   };
 
-  vendorHash = "sha256-JTy9MsTyWvnqtRH0hzezYwgB23mfG7KtI9OmynpcESM=";
+  vendorHash = "sha256-99fMvzVSkZtt4xkxPwgnbWJjJWpVDx1P+XR/4G28ivs=";
 
   ldflags = [
     "-s"

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] civo: 1.5.5 -> 1.6.0
Date: Mon, 02 Nov 2026 17:48:38 +0000
Message-ID: <582330.patch.bc40fec4b0c4@nixpkgs.nixlore.dev>
In-Reply-To: <582330@nixpkgs.nixlore.dev>
References: <582330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582330/commits/bc40fec4b0c4fbd637c64d6980e0d35250539722
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/civo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ci/civo/package.nix b/pkgs/by-name/ci/civo/package.nix
index b2beac385cf1..f4e231bb7efe 100644
--- a/pkgs/by-name/ci/civo/package.nix
+++ b/pkgs/by-name/ci/civo/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "civo";
-  version = "1.5.5";
+  version = "1.6.0";
 
   src = fetchFromGitHub {
     owner = "civo";
     repo = "cli";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-SyKDnzJQm3AX47aWWa+TZ8TzMbTsO1p9AIF0xfS7yTQ=";
+    hash = "sha256-xTduqUmhQwLqWt2qiO9sF/JPAow+J9E+H7rHa4UD1Aw=";
   };
 
-  vendorHash = "sha256-4QnvXhdNpA00CsPcOvEKLVHmaw5UxkM0b4xjbGavkWk=";
+  vendorHash = "sha256-SS8970KlHvrk23UrKV6cm4weEMbrasNjrdW0CmRqXXE=";
 
   nativeBuildInputs = [ installShellFiles ];
 

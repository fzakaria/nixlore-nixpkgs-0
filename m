From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blobfuse: 2.5.5 -> 2.5.6
Date: Sat, 31 Oct 2026 04:29:05 +0000
Message-ID: <581267.patch.5917524a3364@nixpkgs.nixlore.dev>
In-Reply-To: <581267@nixpkgs.nixlore.dev>
References: <581267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581267/commits/5917524a3364b34027a08eec956efda311de7a1c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blobfuse/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bl/blobfuse/package.nix b/pkgs/by-name/bl/blobfuse/package.nix
index 8a0ed318c7d8..fa2bc71e0ee6 100644
--- a/pkgs/by-name/bl/blobfuse/package.nix
+++ b/pkgs/by-name/bl/blobfuse/package.nix
@@ -9,19 +9,19 @@
 }:
 
 let
-  version = "2.5.5";
+  version = "2.5.6";
   src = fetchFromGitHub {
     owner = "Azure";
     repo = "azure-storage-fuse";
     rev = "blobfuse2-${version}";
-    sha256 = "sha256-P68vhxvG/3fOMJeNxf2LS2GJDnojswm/dl6QLDXpiLA=";
+    sha256 = "sha256-jhGEpzTrMNj7JNl9Nqhv3vRh5uwMgRbdiCAKXBY8eKo=";
   };
 in
 buildGoModule {
   pname = "blobfuse";
   inherit version src;
 
-  vendorHash = "sha256-Qm4kKatlQHyYxLFVHuF8w0/sa4iA6Two6rzvcBJqbfU=";
+  vendorHash = "sha256-bDYNXhBr5C+5rx716jUSON+wJDS6pza4yviG6vWjMPs=";
 
   buildInputs = [ fuse3 ];
 

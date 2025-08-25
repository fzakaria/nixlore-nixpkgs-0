From: "Yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] gitlab-container-registry: 4.26.0 -> 4.26.1
Date: Mon, 25 Aug 2025 13:09:54 +0000
Message-ID: <436772.patch.e68aa5b944bc@nixpkgs.nixlore.dev>
In-Reply-To: <436772@nixpkgs.nixlore.dev>
References: <436772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436772/commits/e68aa5b944bc2d89589629d3dcee790eb8b68d82
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.com/gitlab-org/container-registry/-/blob/v4.26.1-gitlab/CHANGELOG.md
---
 pkgs/by-name/gi/gitlab-container-registry/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/gitlab-container-registry/package.nix b/pkgs/by-name/gi/gitlab-container-registry/package.nix
index cae22a7cc72e..57f515333a18 100644
--- a/pkgs/by-name/gi/gitlab-container-registry/package.nix
+++ b/pkgs/by-name/gi/gitlab-container-registry/package.nix
@@ -6,7 +6,7 @@
 
 buildGoModule rec {
   pname = "gitlab-container-registry";
-  version = "4.26.0";
+  version = "4.26.1";
   rev = "v${version}-gitlab";
 
   # nixpkgs-update: no auto update
@@ -14,7 +14,7 @@ buildGoModule rec {
     owner = "gitlab-org";
     repo = "container-registry";
     inherit rev;
-    hash = "sha256-XACKJW5sRXNM4Q24DXEVtjzhVfxoBd+JWHJr1s01ocA=";
+    hash = "sha256-UrpnbxPUJHDNnpxJ1B+lMv9qq3L27bOtHMX/UvvKheE=";
   };
 
   vendorHash = "sha256-J4p3vXLmDFYl/z6crqanlmG1FB4Dq04HLx9IhC3usQ4=";

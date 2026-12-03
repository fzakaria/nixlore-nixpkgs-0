From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker-credential-gcr: 2.2.2 -> 2.2.3
Date: Thu, 03 Dec 2026 08:18:25 +0000
Message-ID: <596974.patch.267f8ffbefb1@nixpkgs.nixlore.dev>
In-Reply-To: <596974@nixpkgs.nixlore.dev>
References: <596974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596974/commits/267f8ffbefb1fdcdcc4532871750bb5eae6b6444
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c823ec1ee2cfb59bed4718058cab8986cd44c6dc)
---
 pkgs/by-name/do/docker-credential-gcr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/docker-credential-gcr/package.nix b/pkgs/by-name/do/docker-credential-gcr/package.nix
index 0fc19f73c3db..1b4b771c961e 100644
--- a/pkgs/by-name/do/docker-credential-gcr/package.nix
+++ b/pkgs/by-name/do/docker-credential-gcr/package.nix
@@ -9,13 +9,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "docker-credential-gcr";
-  version = "2.2.2";
+  version = "2.2.3";
 
   src = fetchFromGitHub {
     owner = "GoogleCloudPlatform";
     repo = "docker-credential-gcr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-o8A5RTcUJ4TBVNxu6QFb+y6dnMTv3mWzSQypAywvito=";
+    hash = "sha256-Ffr0Isxqgb2LcRJys8lFBzewKJ7z/ABTfucYitj0H/8=";
   };
 
   postPatch = ''

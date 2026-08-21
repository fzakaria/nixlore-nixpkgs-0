From: "Duncan Steele" <steeleduncan@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] microhs: remove steeleduncan as maintainer
Date: Fri, 21 Aug 2026 13:09:25 +0000
Message-ID: <555058.patch.2ee0d3d5eb7c@nixpkgs.nixlore.dev>
In-Reply-To: <555058@nixpkgs.nixlore.dev>
References: <555058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555058/commits/2ee0d3d5eb7c9566c5610c8a03d73ca38f753942
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/microhs/common.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/microhs/common.nix b/pkgs/development/compilers/microhs/common.nix
index a94a05d6bf4d..6a9397208dfe 100644
--- a/pkgs/development/compilers/microhs/common.nix
+++ b/pkgs/development/compilers/microhs/common.nix
@@ -54,10 +54,7 @@ let
       homepage = "https://github.com/augustss/MicroHs";
       license = lib.licensesSpdx."Apache-2.0";
       mainProgram = "mhs";
-      maintainers = with lib.maintainers; [
-        AlexandreTunstall
-        steeleduncan
-      ];
+      maintainers = with lib.maintainers; [ AlexandreTunstall ];
       platforms = lib.platforms.all;
     };
   };

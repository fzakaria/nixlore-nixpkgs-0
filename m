From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/84] j-mc-2-obj: update mvnHash after maven package update
Date: Mon, 19 Oct 2026 11:49:53 +0000
Message-ID: <575970.patch.106ee019be86@nixpkgs.nixlore.dev>
In-Reply-To: <575970@nixpkgs.nixlore.dev>
References: <575970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575970/commits/106ee019be86db4968fe7c8716d77afaba8ca6fd
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jm/jmc2obj/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/jm/jmc2obj/package.nix b/pkgs/by-name/jm/jmc2obj/package.nix
index a1c24a6599ab..d5d314c8f1b3 100644
--- a/pkgs/by-name/jm/jmc2obj/package.nix
+++ b/pkgs/by-name/jm/jmc2obj/package.nix
@@ -18,7 +18,7 @@ maven.buildMavenPackage rec {
     hash = "sha256-3+vH1pGJ6I4oobb2vk+J5GrOQrSLNoCuBIC9OsWYCj0=";
   };
 
-  mvnHash = "sha256-y+K6FR0USh4LUyv/w5n3pRVILtMRKg64+3D7yfE1IP8=";
+  mvnHash = "sha256-Bw//GHXmtzrP/tkk9NUijtuLAWeWYKhiVsOoYY9bfYU=";
 
   mvnParameters = "-Dmaven.gitcommitid.skip=true";
 

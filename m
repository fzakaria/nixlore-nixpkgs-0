From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker: 28.3.3 -> 28.4.0
Date: Thu, 04 Sep 2025 13:08:33 +0000
Message-ID: <440156.patch.66de9f91c1f2@nixpkgs.nixlore.dev>
In-Reply-To: <440156@nixpkgs.nixlore.dev>
References: <440156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440156/commits/66de9f91c1f2bc1bcdfac7556f4501317203becf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/docker/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
index 8957fa4718e0..f9a9f8e6d773 100644
--- a/pkgs/applications/virtualization/docker/default.nix
+++ b/pkgs/applications/virtualization/docker/default.nix
@@ -382,9 +382,9 @@ rec {
   };
 
   docker_28 = callPackage dockerGen rec {
-    version = "28.3.3";
+    version = "28.4.0";
     cliRev = "v${version}";
-    cliHash = "sha256-+nYpd9VGzzMPcBUfGM7V9MkrslYHDSUlE0vhTqDGc1s=";
+    cliHash = "sha256-SgePAc+GvjZgymu7VA2whwIFEYAfMVUz9G0ppxeOi7M=";
     mobyRev = "v${version}";
     mobyHash = "sha256-3SWjoF4sXVuYxnENq5n6ZzPJx6BQXnyP8VXTQaaUSFA=";
     runcRev = "v1.2.6";

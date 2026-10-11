From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_git: 24.0.0-unstable-2026-09-20 -> 24.0.0-unstable-2026-10-11
Date: Sun, 11 Oct 2026 21:55:36 +0000
Message-ID: <572981.patch.b1f003b7ff92@nixpkgs.nixlore.dev>
In-Reply-To: <572981@nixpkgs.nixlore.dev>
References: <572981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572981/commits/b1f003b7ff92cf79ce4fef56fca6a4057cab2e3b
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index c740c335536d..63668ea71b14 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -29,9 +29,9 @@ let
     "22.1.8".officialRelease.sha256 = "sha256-SF7wFuh4kXZTytpdgX7vUZItKtRobnVICm+ixze4iG0=";
     "23.1.3".officialRelease.sha256 = "sha256-+e5YvYEbCvvEQbLVIQP5hwPp4tEk6EB270bSEMKv0t4=";
     "24.0.0-git".gitRelease = {
-      rev = "316d12deb7725d55f90c01b72799df18a7d71d81";
-      rev-version = "24.0.0-unstable-2026-09-20";
-      sha256 = "sha256-pmO1sZTiiQ8rx56RnltanWKFq4A/HevJJNar5cWEz0E=";
+      rev = "43e3e437b89ff9c3c9ba37f26e8e43a639555d7c";
+      rev-version = "24.0.0-unstable-2026-10-11";
+      sha256 = "sha256-+nU61TPxynxa3C5lrjQ60Kys9LqQ0rM1Y23r6qG6AlM=";
     };
   }
   // llvmVersions;

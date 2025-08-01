From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] llvmPackages_git: 22.0.0-unstable-2025-07-28 -> 22.0.0-unstable-2025-08-03
Date: Fri, 01 Aug 2025 20:22:22 +0000
Message-ID: <430209.patch.d63acef3a3ab@nixpkgs.nixlore.dev>
In-Reply-To: <430209@nixpkgs.nixlore.dev>
References: <430209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430209/commits/d63acef3a3ab67dd8f810238cd8f8c576900eeb3
X-GitHub-Login: fm7-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index bd6b9b5c501d..41c1db1c66eb 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -34,9 +34,9 @@ let
     "20.1.6".officialRelease.sha256 = "sha256-PfCzECiCM+k0hHqEUSr1TSpnII5nqIxg+Z8ICjmMj0Y=";
     "21.1.0-rc2".officialRelease.sha256 = "sha256-7qE5MAYuB+gr5NmQm+7jJWCarIjoDUtyd8SDiJwvITw=";
     "22.0.0-git".gitRelease = {
-      rev = "90de4a4ac96ef314e3af9c43c516d5aaf105777a";
-      rev-version = "22.0.0-unstable-2025-07-28";
-      sha256 = "sha256-zTxqMegoqoXHFLXZijWsTXny5y2WLdXTwMtiPnY9KLs=";
+      rev = "144cd87088dc82263b25e816c77fc03f29fd1288";
+      rev-version = "22.0.0-unstable-2025-08-03";
+      sha256 = "sha256-DtY1OcpquPQ+dXTyuVggrK5gO7H5xgoZajf/ZONCQ7o=";
     };
   }
   // llvmVersions;

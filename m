From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_git: 22.0.0-unstable-2025-07-20 -> 22.0.0-unstable-2025-07-28
Date: Mon, 28 Jul 2025 07:26:25 +0000
Message-ID: <429016.patch.6adea306df5a@nixpkgs.nixlore.dev>
In-Reply-To: <429016@nixpkgs.nixlore.dev>
References: <429016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429016/commits/6adea306df5a306ece48819ed6b02fe6614173ca
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index 2721bf24f56f..0652049e66ad 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -34,9 +34,9 @@ let
     "20.1.6".officialRelease.sha256 = "sha256-PfCzECiCM+k0hHqEUSr1TSpnII5nqIxg+Z8ICjmMj0Y=";
     "21.1.0-rc1".officialRelease.sha256 = "sha256-EZMG3kNqGTvKSuvslbrtNnyqBCG5C2gN9Y2qHbiuh8Q=";
     "22.0.0-git".gitRelease = {
-      rev = "f3a3270dbca3649b7d56aaa42cb8481fb34e2d67";
-      rev-version = "22.0.0-unstable-2025-07-20";
-      sha256 = "sha256-rMiPa8T2n0IWtOv0SYb+eWWHRfPTBGEb4yCp11gVzRE=";
+      rev = "90de4a4ac96ef314e3af9c43c516d5aaf105777a";
+      rev-version = "22.0.0-unstable-2025-07-28";
+      sha256 = "sha256-zTxqMegoqoXHFLXZijWsTXny5y2WLdXTwMtiPnY9KLs=";
     };
   }
   // llvmVersions;

From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_git: 22.0.0-unstable-2025-10-12 -> 22.0.0-unstable-2025-10-19
Date: Mon, 20 Oct 2025 04:46:01 +0000
Message-ID: <453712.patch.f034d78f5c4e@nixpkgs.nixlore.dev>
In-Reply-To: <453712@nixpkgs.nixlore.dev>
References: <453712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453712/commits/f034d78f5c4e5479fe3089e137174653fe3f28c6
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index e6d8601a1c7a..1c970c62b91c 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -27,9 +27,9 @@ let
     "20.1.8".officialRelease.sha256 = "sha256-ysyB/EYxi2qE9fD5x/F2zI4vjn8UDoo1Z9ukiIrjFGw=";
     "21.1.1".officialRelease.sha256 = "sha256-IB9Z3bIMwfgw2W2Vxo89CmtCM9DfOyV2Ei64nqgHrgc=";
     "22.0.0-git".gitRelease = {
-      rev = "1d0a85a78b7ec7b994b280d30ca125fe58dbbd84";
-      rev-version = "22.0.0-unstable-2025-10-12";
-      sha256 = "sha256-68GnNkVPQ9NGyowndSpqqVBb/2AF9gmSwm38bjxmErQ=";
+      rev = "6afccac4148253d4f9a90ad0a51cba0995f92fad";
+      rev-version = "22.0.0-unstable-2025-10-19";
+      sha256 = "sha256-mQBSRibRygpWIMjICzhza2U8xb/y9EM3SmtnNFfCWpY=";
     };
   }
   // llvmVersions;

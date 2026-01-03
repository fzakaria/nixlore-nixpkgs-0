From: "Mio" <mio@mio19.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages: default to 13
Date: Sat, 03 Jan 2026 00:23:26 +0000
Message-ID: <476431.patch.55472cb97ca0@nixpkgs.nixlore.dev>
In-Reply-To: <476431@nixpkgs.nixlore.dev>
References: <476431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476431/commits/55472cb97ca0781532208cfa0c5cc65821a46d25
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9bce7e6e5c84..9276f6aed425 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2367,7 +2367,7 @@ with pkgs;
 
   cudaPackages_13 = cudaPackages_13_0;
 
-  cudaPackages = recurseIntoAttrs cudaPackages_12;
+  cudaPackages = recurseIntoAttrs cudaPackages_13;
 
   # TODO: move to alias
   cudatoolkit = cudaPackages.cudatoolkit;

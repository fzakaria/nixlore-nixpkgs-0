From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages: 12.8.1 -> 13.0.2
Date: Mon, 31 Aug 2026 17:01:52 +0000
Message-ID: <558472.patch.125fa2c95a0d@nixpkgs.nixlore.dev>
In-Reply-To: <558472@nixpkgs.nixlore.dev>
References: <558472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558472/commits/125fa2c95a0dd9264650a7976ab0a03753fb9dc9
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 22cfe067e556..7e7a7d129a42 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1890,7 +1890,7 @@ with pkgs;
 
   cudaPackages_13 = cudaPackages_13_2;
 
-  cudaPackages = recurseIntoAttrs cudaPackages_12;
+  cudaPackages = recurseIntoAttrs cudaPackages_13;
 
   # TODO: move to alias
   cudatoolkit = cudaPackages.cudatoolkit;

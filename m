From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages_13: 13.3.1 -> 13.4.2
Date: Wed, 30 Sep 2026 13:07:26 +0000
Message-ID: <568658.patch.f40cd099743b@nixpkgs.nixlore.dev>
In-Reply-To: <568658@nixpkgs.nixlore.dev>
References: <568658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568658/commits/f40cd099743b3a45cf62de73a43e105f972c160c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ccfc02caa96b..d625247bf874 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1887,7 +1887,7 @@ with pkgs;
 
   cudaPackages_12 = cudaPackages_12_9;
 
-  cudaPackages_13 = cudaPackages_13_3;
+  cudaPackages_13 = cudaPackages_13_4;
 
   cudaPackages = recurseIntoAttrs cudaPackages_12;
 

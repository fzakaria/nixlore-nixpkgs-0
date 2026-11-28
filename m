From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.efa: add entry to linux-kernels
Date: Sat, 28 Nov 2026 21:10:09 +0000
Message-ID: <594718.patch.8dfc7bf36f00@nixpkgs.nixlore.dev>
In-Reply-To: <594718@nixpkgs.nixlore.dev>
References: <594718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594718/commits/8dfc7bf36f009c6380067b666a4cfdce50c84b29
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
(cherry picked from commit c033094fd0f7557e2ac81be437ae7a091dda4d50)
---
 pkgs/top-level/linux-kernels.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index e4c95705cd43..1def5eaf0715 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -335,6 +335,8 @@ in
           inherit kernel;
         };
 
+        efa = callPackage ../os-specific/linux/efa { };
+
         ethercat = callPackage pkgs.ethercat.kernelModule { };
 
         evdi = callPackage ../os-specific/linux/evdi { };

From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.deepspeed: remove unused inputs
Date: Thu, 03 Sep 2026 10:11:23 +0000
Message-ID: <559477.patch.613376d35d92@nixpkgs.nixlore.dev>
In-Reply-To: <559477@nixpkgs.nixlore.dev>
References: <559477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559477/commits/613376d35d92be80052974eca44b6c52594caa64
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/deepspeed/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/deepspeed/default.nix b/pkgs/development/python-modules/deepspeed/default.nix
index a1948998d407..7542f9b6c0f8 100644
--- a/pkgs/development/python-modules/deepspeed/default.nix
+++ b/pkgs/development/python-modules/deepspeed/default.nix
@@ -24,8 +24,6 @@
   tqdm,
   # cuda-only:
   nvidia-ml-py,
-  # cupy,
-  # cutlass,
 
   # tests
   accelerate,

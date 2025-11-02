From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] incus: 6.14.0 -> 6.15.0
Date: Sun, 02 Nov 2025 02:45:00 +0000
Message-ID: <457693.patch.dcebf265f118@nixpkgs.nixlore.dev>
In-Reply-To: <457693@nixpkgs.nixlore.dev>
References: <457693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457693/commits/dcebf265f11829833e4101ae8542f49eb67cb8a0
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/lxc/incus/releases/tag/v6.15.0
https://discuss.linuxcontainers.org/t/incus-6-15-has-been-released/24333
(cherry picked from commit cc9d4726d0ee15a89645503312ad37ec2bd0be1f)
---
 pkgs/by-name/in/incus/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/incus/package.nix b/pkgs/by-name/in/incus/package.nix
index 5c58eaca42f7..a98c061fddf1 100644
--- a/pkgs/by-name/in/incus/package.nix
+++ b/pkgs/by-name/in/incus/package.nix
@@ -1,7 +1,7 @@
 import ./generic.nix {
-  hash = "sha256-py1QqOmcg51T9EQEYBsOP611vCzZhF4AAqcweo9+D/Q=";
-  version = "6.14.0";
-  vendorHash = "sha256-YRif8fmfXqc5Xn9xI382iko9WUzSucKKqrWEdU0gfSU=";
+  hash = "sha256-HhgAZ/MDNX6v1tBLv4sMHfFQMPoYkTaaWM8aLkl31Mg=";
+  version = "6.15.0";
+  vendorHash = "sha256-pCpOHFWyacJ3K1EyK2Pkezv0Ooj+sFQ3ZmtBmhZJYNE=";
   patches = [ ];
   nixUpdateExtraArgs = [
     "--override-filename=pkgs/by-name/in/incus/package.nix"

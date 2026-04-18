From: "Arian van Putten" <arian.vanputten@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "nixos/amazon-image: default to raw format instead of vpc"
Date: Sat, 18 Apr 2026 15:45:08 +0000
Message-ID: <511177.patch.5b088487cb4f@nixpkgs.nixlore.dev>
In-Reply-To: <511177@nixpkgs.nixlore.dev>
References: <511177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511177/commits/5b088487cb4f5e19d34379150528c2c846abb7a9
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/maintainers/scripts/ec2/amazon-image.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/maintainers/scripts/ec2/amazon-image.nix b/nixos/maintainers/scripts/ec2/amazon-image.nix
index 092d37d42145..e117b1d28d52 100644
--- a/nixos/maintainers/scripts/ec2/amazon-image.nix
+++ b/nixos/maintainers/scripts/ec2/amazon-image.nix
@@ -66,7 +66,7 @@ in
         "qcow2"
         "vpc"
       ];
-      default = "raw";
+      default = "vpc";
       description = "The image format to output";
     };
   };

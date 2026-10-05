From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amazon-ec2-net-utils: 2.7.6 -> 2.7.7
Date: Mon, 05 Oct 2026 19:10:33 +0000
Message-ID: <570592.patch.0d8beb05c0ca@nixpkgs.nixlore.dev>
In-Reply-To: <570592@nixpkgs.nixlore.dev>
References: <570592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570592/commits/0d8beb05c0ca905d2950542d11240cedd4d74915
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amazon-ec2-net-utils/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/am/amazon-ec2-net-utils/package.nix b/pkgs/by-name/am/amazon-ec2-net-utils/package.nix
index 89643eaab65e..9240bc398705 100644
--- a/pkgs/by-name/am/amazon-ec2-net-utils/package.nix
+++ b/pkgs/by-name/am/amazon-ec2-net-utils/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "amazon-ec2-net-utils";
-  version = "2.7.6";
+  version = "2.7.7";
 
   src = fetchFromGitHub {
     owner = "amazonlinux";
     repo = "amazon-ec2-net-utils";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-R21CxvGxVHKE65C0maII+KOiFZs2wtrzf6oDiq15juo=";
+    hash = "sha256-7dkVnjjupHVet/aY9SHtdswDTh2dWlhv0OVgYRRtKuI=";
   };
 
   strictDeps = true;

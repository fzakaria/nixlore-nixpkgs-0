From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tflint-plugins.tflint-ruleset-aws: 0.48.0 -> 0.49.0
Date: Sat, 19 Sep 2026 19:03:10 +0000
Message-ID: <565014.patch.3b51b8377634@nixpkgs.nixlore.dev>
In-Reply-To: <565014@nixpkgs.nixlore.dev>
References: <565014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565014/commits/3b51b83776345ade46b9c7111b4797d67723e45e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/analysis/tflint-plugins/tflint-ruleset-aws.nix    | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/analysis/tflint-plugins/tflint-ruleset-aws.nix b/pkgs/development/tools/analysis/tflint-plugins/tflint-ruleset-aws.nix
index 59dc914c3170..6258de3c414f 100644
--- a/pkgs/development/tools/analysis/tflint-plugins/tflint-ruleset-aws.nix
+++ b/pkgs/development/tools/analysis/tflint-plugins/tflint-ruleset-aws.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "tflint-ruleset-aws";
-  version = "0.48.0";
+  version = "0.49.0";
 
   src = fetchFromGitHub {
     owner = "terraform-linters";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-mcFsjn/lj2pkecI1BVaUwv8Zv11OSN+EIDYGuxrtfrQ=";
+    hash = "sha256-jR6A4/h8EZMU9WfDGWuzW+PsAKxK8Tnv7x34v/mEYHU=";
   };
 
-  vendorHash = "sha256-VWZkNtvlOqF6DX2duFih4nFGrxBAfeIIbtc+9hTiUJo=";
+  vendorHash = "sha256-NGOXV5d9hKsI89Flhq9sfh8lGgQPhQlLbfKtWNOmYnE=";
 
   postPatch = ''
     # some automation for creating new releases on GitHub, which we don't need

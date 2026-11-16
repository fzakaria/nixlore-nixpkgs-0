From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tflint-plugins.tflint-ruleset-aws: 0.49.0 -> 0.50.0
Date: Mon, 16 Nov 2026 18:45:39 +0000
Message-ID: <589122.patch.65802dd547ff@nixpkgs.nixlore.dev>
In-Reply-To: <589122@nixpkgs.nixlore.dev>
References: <589122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589122/commits/65802dd547ff78e17322f8dad55f661999e11045
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/analysis/tflint-plugins/tflint-ruleset-aws.nix    | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/analysis/tflint-plugins/tflint-ruleset-aws.nix b/pkgs/development/tools/analysis/tflint-plugins/tflint-ruleset-aws.nix
index 6258de3c414f..7f6eb7a75bca 100644
--- a/pkgs/development/tools/analysis/tflint-plugins/tflint-ruleset-aws.nix
+++ b/pkgs/development/tools/analysis/tflint-plugins/tflint-ruleset-aws.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "tflint-ruleset-aws";
-  version = "0.49.0";
+  version = "0.50.0";
 
   src = fetchFromGitHub {
     owner = "terraform-linters";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-jR6A4/h8EZMU9WfDGWuzW+PsAKxK8Tnv7x34v/mEYHU=";
+    hash = "sha256-BGPSQGbwiNg8HrfDZWcmEUtnnpkcMRo5IILJhe3IceQ=";
   };
 
-  vendorHash = "sha256-NGOXV5d9hKsI89Flhq9sfh8lGgQPhQlLbfKtWNOmYnE=";
+  vendorHash = "sha256-FqDU7mmGWjyj/pvdslP3tKqTXBPsNmdCqRXJWSvwtGw=";
 
   postPatch = ''
     # some automation for creating new releases on GitHub, which we don't need

From: "techknowlogick" <git@tklk.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terraform: 1.13.2 -> 1.13.3
Date: Wed, 17 Sep 2025 13:57:34 +0000
Message-ID: <443749.patch.7e5b3a3e8119@nixpkgs.nixlore.dev>
In-Reply-To: <443749@nixpkgs.nixlore.dev>
References: <443749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443749/commits/7e5b3a3e8119721b68ffff883ea4281fbcfaafeb
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hashicorp/terraform/compare/v1.13.2...v1.13.3

Changelog: https://github.com/hashicorp/terraform/blob/v1.13.3/CHANGELOG.md
---
 pkgs/applications/networking/cluster/terraform/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/terraform/default.nix b/pkgs/applications/networking/cluster/terraform/default.nix
index 32effa80debb..12b0a90ed4b1 100644
--- a/pkgs/applications/networking/cluster/terraform/default.nix
+++ b/pkgs/applications/networking/cluster/terraform/default.nix
@@ -194,8 +194,8 @@ rec {
   mkTerraform = attrs: pluggable (generic attrs);
 
   terraform_1 = mkTerraform {
-    version = "1.13.2";
-    hash = "sha256-YzPX1PYm8lj3kxOtpenOsiE6zEW8Gq+4UifyP6qDqGw=";
+    version = "1.13.3";
+    hash = "sha256-8C6OxeTjitDMi3J2KIfI6Q+w4FASS6zxjZHfSo7eZko=";
     vendorHash = "sha256-UcsB5cTae55meJ945fvgowch4EBdaTET2+t5KWvpPQ8=";
     patches = [ ./provider-path-0_15.patch ];
     passthru = {

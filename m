From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cf-terraforming: 0.30.0 -> 0.31.0
Date: Mon, 16 Nov 2026 04:14:48 +0000
Message-ID: <588884.patch.fea26591b112@nixpkgs.nixlore.dev>
In-Reply-To: <588884@nixpkgs.nixlore.dev>
References: <588884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588884/commits/fea26591b11231f99098207df401cd21c4cf1810
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cf/cf-terraforming/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cf/cf-terraforming/package.nix b/pkgs/by-name/cf/cf-terraforming/package.nix
index cdff3906c362..b8b4b2cca9c6 100644
--- a/pkgs/by-name/cf/cf-terraforming/package.nix
+++ b/pkgs/by-name/cf/cf-terraforming/package.nix
@@ -10,16 +10,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "cf-terraforming";
-  version = "0.30.0";
+  version = "0.31.0";
 
   src = fetchFromGitHub {
     owner = "cloudflare";
     repo = "cf-terraforming";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-ju/qOwwtBciEfBYZ9W82p2KUF0hoA1UKbt12QWhZ5PQ=";
+    sha256 = "sha256-h+UdwHnfDoDitK8yqV0PpC1+0S93QxbOgMxQmsEXfME=";
   };
 
-  vendorHash = "sha256-7/VRs7BEFLCx7sqIbOFA7b7tQwlpgzeWYUdgankHNCo=";
+  vendorHash = "sha256-ddknRKskM1+zOfOTHKjsTmE3uQL2oqfDBrZEFFk+HmI=";
   ldflags = [
     "-X github.com/cloudflare/cf-terraforming/internal/app/cf-terraforming/cmd.versionString=${finalAttrs.version}"
   ];

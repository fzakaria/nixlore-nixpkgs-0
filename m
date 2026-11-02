From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amazon-cloudwatch-agent: 1.300074.0 -> 1.300074.1
Date: Mon, 02 Nov 2026 19:38:41 +0000
Message-ID: <582374.patch.e840400066fa@nixpkgs.nixlore.dev>
In-Reply-To: <582374@nixpkgs.nixlore.dev>
References: <582374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582374/commits/e840400066fa930b0d1e0d021307da85567455b1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amazon-cloudwatch-agent/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/am/amazon-cloudwatch-agent/package.nix b/pkgs/by-name/am/amazon-cloudwatch-agent/package.nix
index 59c78546a12c..b7309178536e 100644
--- a/pkgs/by-name/am/amazon-cloudwatch-agent/package.nix
+++ b/pkgs/by-name/am/amazon-cloudwatch-agent/package.nix
@@ -11,13 +11,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "amazon-cloudwatch-agent";
-  version = "1.300074.0";
+  version = "1.300074.1";
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = "amazon-cloudwatch-agent";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IgS/gkbxSHIpJ1EVZbWzvU1sYppqUQItPbwN8ASV0G0=";
+    hash = "sha256-HVhs9Mx7yhhN5nDmy/wKNSlAAPk2Aha0vlwnaLADiaE=";
   };
 
   proxyVendor = true; # darwin/linux hash mismatch

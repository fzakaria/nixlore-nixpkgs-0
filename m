From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitbucket-cli: 1.0.0 -> 1.1.0
Date: Tue, 10 Nov 2026 17:39:34 +0000
Message-ID: <586275.patch.a827e0fa2a2f@nixpkgs.nixlore.dev>
In-Reply-To: <586275@nixpkgs.nixlore.dev>
References: <586275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586275/commits/a827e0fa2a2fae73c36d9e9bdf1da0c2ccbaa5fb
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

closes: #586002
---
 pkgs/by-name/bi/bitbucket-cli/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bi/bitbucket-cli/package.nix b/pkgs/by-name/bi/bitbucket-cli/package.nix
index c2b528710cf3..5209aab503cb 100644
--- a/pkgs/by-name/bi/bitbucket-cli/package.nix
+++ b/pkgs/by-name/bi/bitbucket-cli/package.nix
@@ -5,13 +5,15 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "bitbucket-cli";
-  version = "1.0.0";
+  version = "1.1.0";
+
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "swisscom";
     repo = "bitbucket-cli";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-8Qvlv/S5IkRk+2D/Pnb0+FP7ryHh1kSRJCiUjSO0OtI=";
+    hash = "sha256-hcfvVmqdnCaTdazN1Jq0+K8U9zdSATTm4ui8x2abZhM=";
   };
 
   vendorHash = "sha256-xjCY3Ycz5Ty6jTDHNNUWYp2SP8EPhDiwO7+WJBL3lAQ=";

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goimports-reviser: 3.12.6 -> 3.13.2
Date: Sat, 29 Aug 2026 08:51:14 +0000
Message-ID: <557636.patch.aeac62175c98@nixpkgs.nixlore.dev>
In-Reply-To: <557636@nixpkgs.nixlore.dev>
References: <557636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557636/commits/aeac62175c982fbc5946d0a855d0f29958688d86
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goimports-reviser/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/goimports-reviser/package.nix b/pkgs/by-name/go/goimports-reviser/package.nix
index 2d1ad65dfe42..b8228c1d05ed 100644
--- a/pkgs/by-name/go/goimports-reviser/package.nix
+++ b/pkgs/by-name/go/goimports-reviser/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "goimports-reviser";
-  version = "3.12.6";
+  version = "3.13.2";
 
   src = fetchFromGitHub {
     owner = "incu6us";
     repo = "goimports-reviser";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-QFnTiFINWprGuBrRwLFMexIbv6Xu+tq7rTVif7YvLsc=";
+    hash = "sha256-iM3qyBrNKeWY9HXW9q0V3d+eKgS+p74BlOcBAr85uDk=";
   };
   vendorHash = "sha256-aTPzvqIwjZzEq9LHFdebIgbKMwsBOqLbpEWB7rN7cYY=";
 

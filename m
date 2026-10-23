From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] solana-platform-tools_157: 1.57 -> 1.58
Date: Fri, 23 Oct 2026 08:46:14 +0000
Message-ID: <577719.patch.fbe82ad13189@nixpkgs.nixlore.dev>
In-Reply-To: <577719@nixpkgs.nixlore.dev>
References: <577719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577719/commits/fbe82ad13189d0685005bac66057472079b2ce5a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/so/solana-platform-tools/package-versions.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/so/solana-platform-tools/package-versions.nix b/pkgs/by-name/so/solana-platform-tools/package-versions.nix
index d8d540750aef..4ea493a961fe 100644
--- a/pkgs/by-name/so/solana-platform-tools/package-versions.nix
+++ b/pkgs/by-name/so/solana-platform-tools/package-versions.nix
@@ -19,8 +19,8 @@ let
       osx-x86_64 = "sha256-0ctxZYkgB9Ea1y/e0Wx2km5d+p/yhv49mZRAwa80p1g=";
       osx-aarch64 = "sha256-HIs69ehhThxFk5OpXFsZv7zI7ROCKhy1OfrmhHH5v7s=";
     };
-    "1.57" = {
-      linux-x86_64 = "sha256-sPevEErfcm//KmoJ6i6y8tKWXJIpX01ziMCNFA4MKwA=";
+    "1.58" = {
+      linux-x86_64 = "sha256-e4LrQgta69HlWQ2wriXFI+ygZyTUI4rgITlpBTVjbDc=";
       linux-aarch64 = "sha256-8vMckyXLLQAkTfI7ShoJBOUYGc7EnTkjWj7T7iMgN10=";
       osx-x86_64 = "sha256-5vYjGxSeZK1swSYF0PmTQFzlWGKqREBsAjVjFZ+MPK8=";
       osx-aarch64 = "sha256-SMMsLsOsNym1yvH91sQUVJYSXt8EOyZisFhr+8kys0o=";
@@ -96,7 +96,7 @@ let
 in
 {
   solana-platform-tools_154 = mkPlatformTools "1.54";
-  solana-platform-tools_157 = mkPlatformTools "1.57";
+  solana-platform-tools_157 = mkPlatformTools "1.58";
 
-  solana-platform-tools_latest = mkPlatformTools "1.57";
+  solana-platform-tools_latest = mkPlatformTools "1.58";
 }

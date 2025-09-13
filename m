From: "misilelab" <misileminecord@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencode: 0.7.1 -> 0.8.0
Date: Sat, 13 Sep 2025 04:21:05 +0000
Message-ID: <442545.patch.bccf4f6b022d@nixpkgs.nixlore.dev>
In-Reply-To: <442545@nixpkgs.nixlore.dev>
References: <442545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442545/commits/bccf4f6b022db544f3c5964082635adcf46323c9
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/sst/opencode/releases/tag/v0.7.2
https://github.com/sst/opencode/releases/tag/v0.7.3
https://github.com/sst/opencode/releases/tag/v0.7.4
https://github.com/sst/opencode/releases/tag/v0.7.5
https://github.com/sst/opencode/releases/tag/v0.7.7
https://github.com/sst/opencode/releases/tag/v0.7.8
https://github.com/sst/opencode/releases/tag/v0.7.9
https://github.com/sst/opencode/releases/tag/v0.8.0

Signed-off-by: misilelab <misileminecord@gmail.com>
---
 pkgs/by-name/op/opencode/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
index 4b652eb0f54f..f99c569ce2bb 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -22,12 +22,12 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "opencode";
-  version = "0.7.1";
+  version = "0.8.0";
   src = fetchFromGitHub {
     owner = "sst";
     repo = "opencode";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RU4Qq2xGPOdK/GxHAcAaJYrx31ZhZ/fFuOmvyqqr538=";
+    hash = "sha256-Bpxb9BLMxF2z42Ok/yVxEvVmmKxh+WWY2kHyCAHrCx4=";
   };
 
   tui = buildGoModule {
@@ -36,7 +36,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
     modRoot = "packages/tui";
 
-    vendorHash = "sha256-u7jomV6lzr5QMICJ20ED6oAe7euXjsRUjuPl/YiTBfk=";
+    vendorHash = "sha256-de5FtS7iMrbmoLlIjdfrxs2OEI/f1dfU90GIJbvdO50=";
 
     subPackages = [ "cmd/opencode" ];
 

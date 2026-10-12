From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qwen-code: 0.25.0 -> 0.25.1
Date: Mon, 12 Oct 2026 03:22:53 +0000
Message-ID: <573056.patch.ace8ddb471b5@nixpkgs.nixlore.dev>
In-Reply-To: <573056@nixpkgs.nixlore.dev>
References: <573056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573056/commits/ace8ddb471b55fd91274dcbccc8e5b5f34fec0a4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qw/qwen-code/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qw/qwen-code/package.nix b/pkgs/by-name/qw/qwen-code/package.nix
index d7a3cce9adc5..1d491f241d3e 100644
--- a/pkgs/by-name/qw/qwen-code/package.nix
+++ b/pkgs/by-name/qw/qwen-code/package.nix
@@ -70,13 +70,13 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "qwen-code";
-  version = "0.25.0";
+  version = "0.25.1";
 
   src = fetchFromGitHub {
     owner = "QwenLM";
     repo = "qwen-code";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KcfXalXM1+PpSkV61c8lg0QvoYuM9FEoTpLNkxqzw3o=";
+    hash = "sha256-BEm9/J7GoskP4Uz1gayThPcnON2czQm5KzRLbdSodm0=";
   };
 
   pnpmDeps = fetchPnpmDeps {

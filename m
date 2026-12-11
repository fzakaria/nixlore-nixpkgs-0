From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] acr-cli: 0.21 -> 0.22
Date: Fri, 11 Dec 2026 09:50:39 +0000
Message-ID: <600715.patch.0bcaa812be60@nixpkgs.nixlore.dev>
In-Reply-To: <600715@nixpkgs.nixlore.dev>
References: <600715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600715/commits/0bcaa812be60e43ca7a3fe2b25aa653e9a01aaa6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/acr-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ac/acr-cli/package.nix b/pkgs/by-name/ac/acr-cli/package.nix
index f080ac59d1a5..ebcef95164b4 100644
--- a/pkgs/by-name/ac/acr-cli/package.nix
+++ b/pkgs/by-name/ac/acr-cli/package.nix
@@ -8,13 +8,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "acr-cli";
-  version = "0.21";
+  version = "0.22";
 
   src = fetchFromGitHub {
     owner = "Azure";
     repo = "acr-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lJd1Q0LzJDqmfnf78xLTvLrO797hm35A8WmSE+TH62U=";
+    hash = "sha256-byiG1HwSqgX0lKg929eNVQ5BBDpbN20MGBC0Qjpotic=";
   };
 
   vendorHash = null;

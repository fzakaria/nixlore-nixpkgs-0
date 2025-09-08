From: "misilelab" <misileminecord@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencode: 0.6.4 -> 0.6.6
Date: Mon, 08 Sep 2025 23:42:42 +0000
Message-ID: <441333.patch.4eefb7894a01@nixpkgs.nixlore.dev>
In-Reply-To: <441333@nixpkgs.nixlore.dev>
References: <441333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441333/commits/4eefb7894a01d18ec2f8dde01669366395786948
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/sst/opencode/releases/tag/v0.6.5
https://github.com/sst/opencode/releases/tag/v0.6.6
Signed-off-by: misilelab <misileminecord@gmail.com>
---
 pkgs/by-name/op/opencode/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
index 32de93095b16..faedbbdb9c5b 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -22,12 +22,12 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "opencode";
-  version = "0.6.4";
+  version = "0.6.6";
   src = fetchFromGitHub {
     owner = "sst";
     repo = "opencode";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-o7SzDGbWgCh8cMNK+PeLxAw0bQMKFouHdedUslpA6gw=";
+    hash = "sha256-f24G9ZDr0tX7w1tcKcTuhAUZlsG6g9+JWyrDw5mVMhQ=";
   };
 
   tui = buildGoModule {

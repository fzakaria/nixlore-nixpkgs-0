From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.avante-nvim: 0.4.8 -> 0.5.0
Date: Mon, 23 Nov 2026 09:18:45 +0000
Message-ID: <592037.patch.44ca5fe17ac1@nixpkgs.nixlore.dev>
In-Reply-To: <592037@nixpkgs.nixlore.dev>
References: <592037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592037/commits/44ca5fe17ac1918f15c7dca4d32343b7aeca9e81
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vim/plugins/non-generated/avante-nvim/default.nix       | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/avante-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/avante-nvim/default.nix
index fe4df95fd17c..47a4ed9a13cd 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/avante-nvim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/avante-nvim/default.nix
@@ -14,18 +14,18 @@
   perl,
 }:
 let
-  version = "0.4.8";
+  version = "0.5.0";
   src = fetchFromGitHub {
     owner = "yetone";
     repo = "avante.nvim";
     tag = "v${version}";
-    hash = "sha256-Ss+l+ZHWPbYRkBEqJMUj3qb6eZFzb3HJsk3e2+ogvXQ=";
+    hash = "sha256-HwCLzqKdVtg1FqaTraDbGvbxsOHA9vYrvGNOrjE8Bbo=";
   };
   avante-nvim-lib = rustPlatform.buildRustPackage {
     pname = "avante-nvim-lib";
     inherit version src;
 
-    cargoHash = "sha256-D+5CFU1gejqNTXG8F1Y7Dx8sTyfeLYmHAZYgAoDo+G0=";
+    cargoHash = "sha256-pUJgkGL5CQJPvJTo9AEnF77bZZmpcXAZkoxSm4zTw/E=";
 
     nativeBuildInputs = [
       pkg-config

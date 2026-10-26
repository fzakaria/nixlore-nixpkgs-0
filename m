From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.azdavis.millet: 0.15.2 -> 0.15.3
Date: Mon, 26 Oct 2026 08:20:00 +0000
Message-ID: <579121.patch.d562012d3c36@nixpkgs.nixlore.dev>
In-Reply-To: <579121@nixpkgs.nixlore.dev>
References: <579121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579121/commits/d562012d3c36e6d9517f837916bfc91f16f265f6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/azdavis.millet/default.nix      | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/azdavis.millet/default.nix b/pkgs/applications/editors/vscode/extensions/azdavis.millet/default.nix
index 370cd2ee9ec1..d50aa8858e55 100644
--- a/pkgs/applications/editors/vscode/extensions/azdavis.millet/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/azdavis.millet/default.nix
@@ -10,8 +10,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "Millet";
     publisher = "azdavis";
-    version = "0.15.2";
-    hash = "sha256-mtI4IW+xBIuo11ctTIv5/6LOXVStD3YqSYkIQYJWqmo=";
+    version = "0.15.3";
+    hash = "sha256-bO3DzRWuj8sqo5FFl8ugtKoWbIyRgPE5EaNlybvubwI=";
   };
   nativeBuildInputs = [
     jq

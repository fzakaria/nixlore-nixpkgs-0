From: "adeci" <alex.decious@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vscode-extensions.anthropic.claude-code: 2.0.70 -> 2.0.72
Date: Wed, 17 Dec 2025 05:55:15 +0000
Message-ID: <471569.patch.8b27e8b3de78@nixpkgs.nixlore.dev>
In-Reply-To: <471569@nixpkgs.nixlore.dev>
References: <471569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471569/commits/8b27e8b3de787468bf8e7774cd3a0eaa789b3163
X-GitHub-Login: adeci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/anthropic.claude-code/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix b/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
index 02b7d2fb8317..22af4b55c4f7 100644
--- a/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
@@ -7,8 +7,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "claude-code";
     publisher = "anthropic";
-    version = "2.0.70";
-    hash = "sha256-ed2oYB6G9EuSRqgt18W69JS73+uf6vqXtwQ1ZY+eWy8=";
+    version = "2.0.72";
+    hash = "sha256-nfzcm8lEtZl3vD129rtpV4Oc5vKW7SKyZHfFg1jd8hU=";
   };
 
   meta = {

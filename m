From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.leonardssh.vscord: 5.3.5 -> 5.3.8
Date: Thu, 11 Dec 2025 12:50:35 +0000
Message-ID: <469893.patch.5a65d8abd1c3@nixpkgs.nixlore.dev>
In-Reply-To: <469893@nixpkgs.nixlore.dev>
References: <469893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469893/commits/5a65d8abd1c3acb7e3356a4d99367ad5abdcbedd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/leonardssh/vscord/releases/tag/v5.3.8
Diff: https://github.com/leonardssh/vscord/compare/v5.3.5...v5.3.8
(cherry picked from commit 643b7b8041378652d19ef43dce269fd496ce1abc)
---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index ddeabd28c6cb..7147998c959a 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -2806,8 +2806,8 @@ let
         mktplcRef = {
           name = "vscord";
           publisher = "leonardssh";
-          version = "5.3.5";
-          hash = "sha256-b5osn7UeSkr8gnLZ/PkrxS0WmgHUwfS0jnwTc1Uw0Sg=";
+          version = "5.3.8";
+          hash = "sha256-tqyhu6pa+UFwCYpS3xioeSw4oET0TFfQmJ8hsSz3q/k=";
         };
         meta = {
           description = "Highly customizable Discord Rich Presence extension for Visual Studio Code";

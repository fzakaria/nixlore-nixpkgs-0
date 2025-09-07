From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.redhat.java: 1.44.0 -> 1.45.0
Date: Sun, 07 Sep 2025 06:45:15 +0000
Message-ID: <440836.patch.17de4d6d937f@nixpkgs.nixlore.dev>
In-Reply-To: <440836@nixpkgs.nixlore.dev>
References: <440836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440836/commits/17de4d6d937fdf07e30ab59673b7b1b347861650
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 6c7b7e966995..096ed8e2bff5 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -3862,8 +3862,8 @@ let
         mktplcRef = {
           publisher = "redhat";
           name = "java";
-          version = "1.44.0";
-          hash = "sha256-KlB0YlAIdVMuLzBv5S9DbANBBDQoTog1FC8ykFeTvnM=";
+          version = "1.45.0";
+          hash = "sha256-aLyAU5J+65Cw3UsYey9Y2/bSMWFiz3TNOwBBvjev8dY=";
         };
         buildInputs = [ jdk ];
         meta = {

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.banacorn.agda-mode: 0.10.12 -> 0.12.0
Date: Tue, 08 Dec 2026 06:35:55 +0000
Message-ID: <599085.patch.e19367c8b18e@nixpkgs.nixlore.dev>
In-Reply-To: <599085@nixpkgs.nixlore.dev>
References: <599085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599085/commits/e19367c8b18eaca5848474b11876ef8a9eb9c5da
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 1320bd884123..850b68f90162 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -500,8 +500,8 @@ let
         mktplcRef = {
           publisher = "banacorn";
           name = "agda-mode";
-          version = "0.10.12";
-          hash = "sha256-XfRc8NEHWOZmDInwy/X9Qe7ehGFZU1GBy9//mUd5g3E=";
+          version = "0.12.0";
+          hash = "sha256-I3zzZhlmQr5BytiN/B+hB8AfDhZ46cNE5bFQQKs2J0w=";
         };
         meta = {
           changelog = "https://marketplace.visualstudio.com/items/banacorn.agda-mode/changelog";

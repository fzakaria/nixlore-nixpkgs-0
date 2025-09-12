From: "Daniel Kressner" <989603+kressnerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-extensions.rooveterinaryinc.roo-cline: 3.32.1 -> 3.33.1
Date: Fri, 12 Sep 2025 10:52:46 +0000
Message-ID: <442338.patch.55473da78bb2@nixpkgs.nixlore.dev>
In-Reply-To: <442338@nixpkgs.nixlore.dev>
References: <442338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442338/commits/55473da78bb2318cc36237a588f6a3707d934c31
X-GitHub-Login: kressnerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/rooveterinaryinc.roo-cline/default.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/rooveterinaryinc.roo-cline/default.nix b/pkgs/applications/editors/vscode/extensions/rooveterinaryinc.roo-cline/default.nix
index f9b4dda1e2b5..46e0b646a2d3 100644
--- a/pkgs/applications/editors/vscode/extensions/rooveterinaryinc.roo-cline/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/rooveterinaryinc.roo-cline/default.nix
@@ -8,8 +8,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     publisher = "RooVeterinaryInc";
     name = "roo-cline";
-    version = "3.32.1";
-    hash = "sha256-pEWWvePC30X0RuAwLsgoWwYqigkocjMjQNIiGDC80Fk=";
+    version = "3.33.1";
+    hash = "sha256-F9iQKh+OITlxNbFQf/IVoyeTkmo7S17nv6jq5GT7xCQ=";
   };
 
   passthru.updateScript = vscode-extension-update-script { };

From: "Adam" <45126464+KeyZox71@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Apply suggestions from code review
Date: Sat, 09 Aug 2025 13:08:12 +0000
Message-ID: <432254.patch.9de41fd7e612@nixpkgs.nixlore.dev>
In-Reply-To: <432254@nixpkgs.nixlore.dev>
References: <432254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432254/commits/9de41fd7e612d38718e129f8a3eb23f84303900a
X-GitHub-Login: KeyZox71
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Acid Bong <acidbong@tilde.club>
---
 pkgs/applications/editors/vscode/extensions/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 9b7c82419284..2739995428f7 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -5606,7 +5606,7 @@ let
         };
       };
 
-      zxwy9.evenbettercomments = buildVscodeMarketplaceExtension {
+      zxwy9.evenbettercomments = buildVscodeMarketplaceExtension rec {
         mktplcRef = {
           name = "evenbettercomments";
           publisher = "Tion";
@@ -5616,7 +5616,8 @@ let
         meta = {
           description = "Improve your code commenting by using stylised comments for Alerts, Infos, Warnings, TODOs, and more!";
           downloadPage = "https://marketplace.visualstudio.com/items?itemName=Tion.evenbettercomments";
-          homepage = "";
+          homepage = "https://github.com/Zxynine/EvenBetterComments";
+          changelog = "https://github.com/Zxynine/EvenBetterComments/blob/${mktplcRef.version}/CHANGELOG.md";
           license = lib.licenses.mit;
           maintainers = [ ];
         };

From: "cassis163" <c.aangeenbrug@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] maintainers: add cassis163
Date: Sun, 15 Mar 2026 17:10:13 +0000
Message-ID: <500150.patch.d04013accc6f@nixpkgs.nixlore.dev>
In-Reply-To: <500150@nixpkgs.nixlore.dev>
References: <500150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500150/commits/d04013accc6f954d0831a0f274d27bef35fd2512
X-GitHub-Login: cassis163
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                             | 6 ++++++
 .../vscode/extensions/sst-dev.opencode-beta/default.nix     | 2 +-
 .../editors/vscode/extensions/sst-dev.opencode/default.nix  | 2 +-
 3 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index bb37e0498980..dfbf11b57ec7 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4451,6 +4451,12 @@
     githubId = 1945;
     name = "Casey Rodarmor";
   };
+  cassis163 = {
+    email = "c.aangeenbrug@protonmail.com";
+    github = "cassis163";
+    githubId = 42798012;
+    name = "Casper Aangeenbrug";
+  };
   catap = {
     email = "kirill@korins.ky";
     github = "catap";
diff --git a/pkgs/applications/editors/vscode/extensions/sst-dev.opencode-beta/default.nix b/pkgs/applications/editors/vscode/extensions/sst-dev.opencode-beta/default.nix
index f8cd972b29a0..d9e48bc001a4 100644
--- a/pkgs/applications/editors/vscode/extensions/sst-dev.opencode-beta/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/sst-dev.opencode-beta/default.nix
@@ -16,6 +16,6 @@ vscode-utils.buildVscodeMarketplaceExtension {
     downloadPage = "https://marketplace.visualstudio.com/items?itemName=sst-dev.opencode-v2";
     homepage = "https://github.com/anomalyco/opencode";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [cassis163];
+    maintainers = with lib.maintainers; [ cassis163 ];
   };
 }
diff --git a/pkgs/applications/editors/vscode/extensions/sst-dev.opencode/default.nix b/pkgs/applications/editors/vscode/extensions/sst-dev.opencode/default.nix
index f9dbede8f9a3..024fffaf1bdd 100644
--- a/pkgs/applications/editors/vscode/extensions/sst-dev.opencode/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/sst-dev.opencode/default.nix
@@ -16,6 +16,6 @@ vscode-utils.buildVscodeMarketplaceExtension {
     downloadPage = "https://marketplace.visualstudio.com/items?itemName=sst-dev.opencode";
     homepage = "https://github.com/anomalyco/opencode";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [cassis163];
+    maintainers = with lib.maintainers; [ cassis163 ];
   };
 }

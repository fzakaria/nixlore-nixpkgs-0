From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.sysdig.sysdig-vscode-ext: 0.2.17 -> 0.2.18
Date: Sat, 10 Oct 2026 21:25:11 +0000
Message-ID: <572607.patch.42fa831c0336@nixpkgs.nixlore.dev>
In-Reply-To: <572607@nixpkgs.nixlore.dev>
References: <572607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572607/commits/42fa831c0336bcb602351fef62508ffdab2ae224
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/sysdig.sysdig-vscode-ext/default.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/sysdig.sysdig-vscode-ext/default.nix b/pkgs/applications/editors/vscode/extensions/sysdig.sysdig-vscode-ext/default.nix
index f1a77d0952be..91da55a90468 100644
--- a/pkgs/applications/editors/vscode/extensions/sysdig.sysdig-vscode-ext/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/sysdig.sysdig-vscode-ext/default.nix
@@ -7,8 +7,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "sysdig-vscode-ext";
     publisher = "sysdig";
-    version = "0.2.17";
-    hash = "sha256-8qYDp6IcUvlFdCPmMozHVocsgGqK8b2+tve1wBO3bhU=";
+    version = "0.2.18";
+    hash = "sha256-SzQ+q0gKHr3q7GNXoEiUtOjpfIt0gg9IZ3zogxtmx+0=";
   };
 
   meta = {

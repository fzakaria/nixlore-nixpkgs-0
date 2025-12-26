From: "n" <54501296+2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/vscode: policies opt description update
Date: Fri, 26 Dec 2025 13:21:24 +0000
Message-ID: <474330.patch.c2eef345d9b5@nixpkgs.nixlore.dev>
In-Reply-To: <474330@nixpkgs.nixlore.dev>
References: <474330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474330/commits/c2eef345d9b58388b12bd22da7d6a986e0ac6ccb
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/vscode.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/vscode.nix b/nixos/modules/programs/vscode.nix
index 7677857b883f..75b82d28aed3 100644
--- a/nixos/modules/programs/vscode.nix
+++ b/nixos/modules/programs/vscode.nix
@@ -45,7 +45,10 @@ in
           "TelemetryLevel" = "off";
         }
       '';
-      description = "System-wide policies for VS Code in /etc/vscode/policy.json";
+      description = ''
+        System-wide policies for VSCode in `/etc/vscode/policy.json`.
+        See <https://code.visualstudio.com/docs/setup/enterprise#_centrally-manage-vs-code-settings> for more information.
+      '';
     };
 
     finalPackage = lib.mkOption {

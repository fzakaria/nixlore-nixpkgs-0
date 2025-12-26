From: "n" <54501296+2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/vscode: finalize and fmt
Date: Fri, 26 Dec 2025 13:21:26 +0000
Message-ID: <474330.patch.981028f29a50@nixpkgs.nixlore.dev>
In-Reply-To: <474330@nixpkgs.nixlore.dev>
References: <474330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474330/commits/981028f29a50a99f011a502db18052304a88feb3
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/vscode.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/vscode.nix b/nixos/modules/programs/vscode.nix
index 409957e9568c..86a09990a432 100644
--- a/nixos/modules/programs/vscode.nix
+++ b/nixos/modules/programs/vscode.nix
@@ -66,7 +66,7 @@ in
     ];
 
     environment.etc."vscode/policy.json" = lib.mkIf (cfg.policies != { }) {
-      text = json.generate "policy.json" cfg.policies;
+      source = format.generate "policy.json" cfg.policies;
     };
 
     environment.variables.EDITOR = lib.mkIf cfg.defaultEditor (

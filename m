From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/16] nixos/gitea-actions-runner: sort inherited lib functions
Date: Sat, 31 Jan 2026 11:13:19 +0000
Message-ID: <485596.patch.b7fbc3812476@nixpkgs.nixlore.dev>
In-Reply-To: <485596@nixpkgs.nixlore.dev>
References: <485596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485596/commits/b7fbc3812476e5335d0bd00d214a9e2e6b6fc69b
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 .../continuous-integration/gitea-actions-runner.nix         | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/gitea-actions-runner.nix b/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
index 3f7643a941d0..e6c8c57675aa 100644
--- a/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
+++ b/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
@@ -14,15 +14,15 @@ let
     escapeShellArg
     hasInfix
     hasSuffix
-    optionalAttrs
-    optionals
     literalExpression
     mapAttrs'
     mkEnableOption
+    mkIf
     mkOption
     mkPackageOption
-    mkIf
     nameValuePair
+    optionalAttrs
+    optionals
     types
     ;
 

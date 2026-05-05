From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gitea-actions-runner: remove me as maintainer
Date: Tue, 05 May 2026 00:12:32 +0000
Message-ID: <516686.patch.e0803930e5fb@nixpkgs.nixlore.dev>
In-Reply-To: <516686@nixpkgs.nixlore.dev>
References: <516686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516686/commits/e0803930e5fb9e4f3c4f8e33f0531e97eec756b3
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not interested in maintaining this module any longer.
---
 .../services/continuous-integration/gitea-actions-runner.nix  | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/gitea-actions-runner.nix b/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
index 3f7643a941d0..4ea0103e989c 100644
--- a/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
+++ b/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
@@ -53,9 +53,7 @@ let
     || (instance.token != null && instance.tokenFile == null);
 in
 {
-  meta.maintainers = with lib.maintainers; [
-    hexa
-  ];
+  meta.maintainers = [ ];
 
   options.services.gitea-actions-runner = with types; {
     package = mkPackageOption pkgs "gitea-actions-runner" { };

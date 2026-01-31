From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/16] nixos/gitea-actions-runner: add sigmasquadron as maintainer
Date: Sat, 31 Jan 2026 11:13:24 +0000
Message-ID: <485596.patch.9bddcc9b02ab@nixpkgs.nixlore.dev>
In-Reply-To: <485596@nixpkgs.nixlore.dev>
References: <485596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485596/commits/9bddcc9b02ababd7108cb3bcbd81a6caab61ddf1
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 .../services/continuous-integration/gitea-actions-runner.nix     | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/continuous-integration/gitea-actions-runner.nix b/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
index 9375a7ff7ab9..69d3f1cb7560 100644
--- a/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
+++ b/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
@@ -39,6 +39,7 @@ in
 {
   meta.maintainers = with maintainers; [
     hexa
+    sigmasquadron
   ];
 
   options.services.gitea-actions-runner = with types; {

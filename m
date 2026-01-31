From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/16] nixos/gitea-actions-runner: minor description improvements
Date: Sat, 31 Jan 2026 11:13:27 +0000
Message-ID: <485596.patch.0c4559afcc71@nixpkgs.nixlore.dev>
In-Reply-To: <485596@nixpkgs.nixlore.dev>
References: <485596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485596/commits/0c4559afcc71f10633df62b85f91f64871bd8d5f
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 .../continuous-integration/gitea-actions-runner.nix  | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/gitea-actions-runner.nix b/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
index a75e3801c144..3ae4d4762e15 100644
--- a/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
+++ b/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
@@ -116,14 +116,14 @@ in
               Labels used to map jobs to their runtime environment. Changing these
               labels currently requires a new registration token.
 
-              Many common actions require bash, git and nodejs, as well as a filesystem
-              that follows the filesystem hierarchy standard.
+              Many common actions require `bash`, `git` and `nodejs`, as well as a
+              filesystem that follows the filesystem hierarchy standard.
             '';
           };
           settings = mkOption {
             description = ''
-              Configuration for `act_runner daemon`.
-              See <https://gitea.com/gitea/act_runner/src/branch/main/internal/pkg/config/config.example.yaml> for an example configuration
+              Configuration for the `act_runner` daemon.
+              See <https://gitea.com/gitea/act_runner/src/branch/main/internal/pkg/config/config.example.yaml> for an example configuration.
             '';
 
             type = types.submodule {
@@ -158,8 +158,8 @@ in
               ]
             '';
             description = ''
-              List of packages, that are available to actions, when the runner is configured
-              with a host execution label.
+              List of packages that are available to actions when the runner
+              is configured with a host execution label.
             '';
           };
         };

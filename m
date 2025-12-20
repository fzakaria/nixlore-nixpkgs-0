From: =?utf-8?q?Gabriel_N=C3=BCtzi?= <gnuetzi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fix: apply review changes
Date: Sat, 20 Dec 2025 17:29:52 +0000
Message-ID: <472761.patch.8fa348c4ba66@nixpkgs.nixlore.dev>
In-Reply-To: <472761@nixpkgs.nixlore.dev>
References: <472761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472761/commits/8fa348c4ba665fb5e7715c6b7871b0c97364e3d4
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Copilot <175728472+Copilot@users.noreply.github.com>
---
 nixos/modules/services/misc/gitlab.md               | 2 +-
 nixos/tests/gitlab/runner/podman-runner/default.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/gitlab.md b/nixos/modules/services/misc/gitlab.md
index 0e29071d222d..b583836e2ff7 100644
--- a/nixos/modules/services/misc/gitlab.md
+++ b/nixos/modules/services/misc/gitlab.md
@@ -145,7 +145,7 @@ configure a Gitlab Runner with caching and reasonably good security practices.
 
 ## Example: Gitlab Runner with `podman` and Nix Store Caching
 
-The [VM tested `podman-runner`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/continuous-integration/gitlab-runner/runner.nix)
+The [VM tested `podman-runner`](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/gitlab/runner/podman-runner/default.nix)
 (a NixOS module for reuse) configures an advanced Gitlab runner with the following features:
 
 - The executor is `podman` which gives you better additional safety than
diff --git a/nixos/tests/gitlab/runner/podman-runner/default.nix b/nixos/tests/gitlab/runner/podman-runner/default.nix
index bbc9d7d75fef..e9a0818d5c28 100644
--- a/nixos/tests/gitlab/runner/podman-runner/default.nix
+++ b/nixos/tests/gitlab/runner/podman-runner/default.nix
@@ -38,7 +38,7 @@
 #
 # Debugging on the VM:
 #
-# - You can use `journalclt -u gitlab-runner.service`.
+# - You can use `journalctl -u gitlab-runner.service`.
 #
 # - To run a job container use:
 #   ```bash

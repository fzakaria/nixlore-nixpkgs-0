From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman: check man pages during build
Date: Wed, 03 Sep 2025 22:43:45 +0000
Message-ID: <438409.c3251038294@nixpkgs.nixlore.dev>
In-Reply-To: <438409@nixpkgs.nixlore.dev>
References: <438409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438409#issuecomment-3251038294
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 438409`
Commit: `1f19ab985d2970ac4ebd5b80648a849b1e74e426`

---
### `x86_64-linux`

  :white_check_mark: 15 packages built:

- ansible-builder (python313Packages.ansible-builder)
- ansible-builder.dist (python313Packages.ansible-builder.dist)
- ansible-navigator
- ansible-navigator.dist
- apx
- apx-gui
- out-of-tree
- podman
- podman-desktop
- podman.man
- python312Packages.ansible-builder
- python312Packages.ansible-builder.dist
- ramalama
- ramalama.dist
- sh4d0wup

---
### `aarch64-linux`

  :white_check_mark: 15 packages built:

- ansible-builder (python313Packages.ansible-builder)
- ansible-builder.dist (python313Packages.ansible-builder.dist)
- ansible-navigator
- ansible-navigator.dist
- apx
- apx-gui
- out-of-tree
- podman
- podman-desktop
- podman.man
- python312Packages.ansible-builder
- python312Packages.ansible-builder.dist
- ramalama
- ramalama.dist
- sh4d0wup

---
### `x86_64-darwin`

  :x: 13 packages failed to build:

- ansible-builder (python313Packages.ansible-builder)
- ansible-builder.dist (python313Packages.ansible-builder.dist)
- ansible-navigator
- ansible-navigator.dist
- out-of-tree
- podman
- podman-desktop
- podman.man
- python312Packages.ansible-builder
- python312Packages.ansible-builder.dist
- ramalama
- ramalama.dist
- sh4d0wup

---
### `aarch64-darwin`

  :x: 13 packages failed to build:

- ansible-builder (python313Packages.ansible-builder)
- ansible-builder.dist (python313Packages.ansible-builder.dist)
- ansible-navigator
- ansible-navigator.dist
- out-of-tree
- podman
- podman-desktop
- podman.man
- python312Packages.ansible-builder
- python312Packages.ansible-builder.dist
- ramalama
- ramalama.dist
- sh4d0wup

---

Error logs: `x86_64-darwin`

podman
<pre>install  -d -m 755 /nix/store/lzyyn5259bpnscn2pmk6j5hfwl3rldp8-podman-5.6.0/share/man/man1
install  -d -m 755 /nix/store/lzyyn5259bpnscn2pmk6j5hfwl3rldp8-podman-5.6.0/share/man/man5
install  -d -m 755 /nix/store/lzyyn5259bpnscn2pmk6j5hfwl3rldp8-podman-5.6.0/share/man/man7
install  -m 644 docs/build/man/podman-artifact-add.1 docs/build/man/podman-artifact-extract.1 docs/build/man/podman-artifact-inspect.1 docs/build/man/podman-artifact-ls.1 docs/build/man/podman-artifact-pull.1 docs/build/man/podman-artifact-push.1 docs/build/man/podman-artifact-rm.1 docs/build/man/podman-artifact.1 docs/build/man/podman-attach.1 docs/build/man/podman-auto-update.1 docs/build/man/podman-build.1 docs/build/man/podman-commit.1 docs/build/man/podman-completion.1 docs/build/man/podman-compose.1 docs/build/man/podman-container-checkpoint.1 docs/build/man/podman-container-cleanup.1 docs/build/man/podman-container-clone.1 docs/build/man/podman-container-diff.1 docs/build/man/podman-container-exists.1 docs/build/man/podman-container-inspect.1 docs/build/man/podman-container-prune.1 docs/build/man/podman-container-restore.1 docs/build/man/podman-container-runlabel.1 docs/build/man/podman-container.1 docs/build/man/podman-cp.1 docs/build/man/podman-create.1 docs/build/man/podman-diff.1 docs/build/man/podman-events.1 docs/build/man/podman-exec.1 docs/build/man/podman-export.1 docs/build/man/podman-farm-build.1 docs/build/man/podman-farm-create.1 docs/build/man/podman-farm-list.1 docs/build/man/podman-farm-remove.1 docs/build/man/podman-farm-update.1 docs/build/man/podman-farm.1 docs/build/man/podman-generate-spec.1 docs/build/man/podman-generate-systemd.1 docs/build/man/podman-generate.1 docs/build/man/podman-healthcheck-run.1 docs/build/man/podman-healthcheck.1 docs/build/man/podman-history.1 docs/build/man/podman-image-diff.1 docs/build/man/podman-image-exists.1 docs/build/man/podman-image-inspect.1 docs/build/man/podman-image-mount.1 docs/build/man/podman-image-prune.1 docs/build/man/podman-image-scp.1 docs/build/man/podman-image-sign.1 docs/build/man/podman-image-tree.1 docs/build/man/podman-image-trust.1 docs/build/man/podman-image-unmount.1 docs/build/man/podman-image.1 docs/build/man/podman-images.1 docs/build/man/podman-import.1 docs/build/man/podman-info.1 docs/build/man/podman-init.1 docs/build/man/podman-inspect.1 docs/build/man/podman-kill.1 docs/build/man/podman-kube-apply.1 docs/build/man/podman-kube-down.1 docs/build/man/podman-kube-generate.1 docs/build/man/podman-kube-play.1 docs/build/man/podman-kube.1 docs/build/man/podman-load.1 docs/build/man/podman-login.1 docs/build/man/podman-logout.1 docs/build/man/podman-logs.1 docs/build/man/podman-machine-cp.1 docs/build/man/podman-machine-info.1 docs/build/man/podman-machine-init.1 docs/build/man/podman-machine-inspect.1 docs/build/man/podman-machine-list.1 docs/build/man/podman-machine-os-apply.1 docs/build/man/podman-machine-os.1 docs/build/man/podman-machine-reset.1 docs/build/man/podman-machine-rm.1 docs/build/man/podman-machine-set.1 docs/build/man/podman-machine-ssh.1 docs/build/man/podman-machine-start.1 docs/build/man/podman-machine-stop.1 docs/build/man/podman-machine.1 docs/build/man/podman-manifest-add.1 docs/build/man/podman-manifest-annotate.1 docs/build/man/podman-manifest-create.1 docs/build/man/podman-manifest-exists.1 docs/build/man/podman-manifest-inspect.1 docs/build/man/podman-manifest-push.1 docs/build/man/podman-manifest-remove.1 docs/build/man/podman-manifest-rm.1 docs/build/man/podman-manifest.1 docs/build/man/podman-mount.1 docs/build/man/podman-network-connect.1 docs/build/man/podman-network-create.1 docs/build/man/podman-network-disconnect.1 docs/build/man/podman-network-exists.1 docs/build/man/podman-network-inspect.1 docs/build/man/podman-network-ls.1 docs/build/man/podman-network-prune.1 docs/build/man/podman-network-reload.1 docs/build/man/podman-network-rm.1 docs/build/man/podman-network-update.1 docs/build/man/podman-network.1 docs/build/man/podman-pause.1 docs/build/man/podman-pod-clone.1 docs/build/man/podman-pod-create.1 docs/build/man/podman-pod-exists.1 docs/build/man/podman-pod-inspect.1 docs/build/man/podman-pod-kill.1 docs/build/man/podman-pod-logs.1 docs/build/man/podman-pod-pause.1 docs/build/man/podman-pod-prune.1 docs/build/man/podman-pod-ps.1 docs/build/man/podman-pod-restart.1 docs/build/man/podman-pod-rm.1 docs/build/man/podman-pod-start.1 docs/build/man/podman-pod-stats.1 docs/build/man/podman-pod-stop.1 docs/build/man/podman-pod-top.1 docs/build/man/podman-pod-unpause.1 docs/build/man/podman-pod.1 docs/build/man/podman-port.1 docs/build/man/podman-ps.1 docs/build/man/podman-pull.1 docs/build/man/podman-push.1 docs/build/man/podman-quadlet-install.1 docs/build/man/podman-quadlet-list.1 docs/build/man/podman-quadlet-print.1 docs/build/man/podman-quadlet-rm.1 docs/build/man/podman-quadlet.1 docs/build/man/podman-remote.1 docs/build/man/podman-rename.1 docs/build/man/podman-restart.1 docs/build/man/podman-rm.1 docs/build/man/podman-rmi.1 docs/build/man/podman-run.1 docs/build/man/podman-save.1 docs/build/man/podman-search.1 docs/build/man/podman-secret-create.1 docs/build/man/podman-secret-exists.1 docs/build/man/podman-secret-inspect.1 docs/build/man/podman-secret-ls.1 docs/build/man/podman-secret-rm.1 docs/build/man/podman-secret.1 docs/build/man/podman-start.1 docs/build/man/podman-stats.1 docs/build/man/podman-stop.1 docs/build/man/podman-system-check.1 docs/build/man/podman-system-connection-add.1 docs/build/man/podman-system-connection-default.1 docs/build/man/podman-system-connection-list.1 docs/build/man/podman-system-connection-remove.1 docs/build/man/podman-system-connection-rename.1 docs/build/man/podman-system-connection.1 docs/build/man/podman-system-df.1 docs/build/man/podman-system-migrate.1 docs/build/man/podman-system-prune.1 docs/build/man/podman-system-renumber.1 docs/build/man/podman-system-reset.1 docs/build/man/podman-system-service.1 docs/build/man/podman-system.1 docs/build/man/podman-tag.1 docs/build/man/podman-top.1 docs/build/man/podman-unmount.1 docs/build/man/podman-unpause.1 docs/build/man/podman-unshare.1 docs/build/man/podman-untag.1 docs/build/man/podman-update.1 docs/build/man/podman-version.1 docs/build/man/podman-volume-create.1 docs/build/man/podman-volume-exists.1 docs/build/man/podman-volume-export.1 docs/build/man/podman-volume-import.1 docs/build/man/podman-volume-inspect.1 docs/build/man/podman-volume-ls.1 docs/build/man/podman-volume-mount.1 docs/build/man/podman-volume-prune.1 docs/build/man/podman-volume-reload.1 docs/build/man/podman-volume-rm.1 docs/build/man/podman-volume-unmount.1 docs/build/man/podman-volume.1 docs/build/man/podman-wait.1 docs/build/man/podman.1 docs/build/man/podmansh.1 /nix/store/lzyyn5259bpnscn2pmk6j5hfwl3rldp8-podman-5.6.0/share/man/man1
install  -m 644 docs/source/markdown/links/*1 /nix/store/lzyyn5259bpnscn2pmk6j5hfwl3rldp8-podman-5.6.0/share/man/man1
install  -m 644 docs/build/man/podman-systemd.unit.5 /nix/store/lzyyn5259bpnscn2pmk6j5hfwl3rldp8-podman-5.6.0/share/man/man5
install  -m 644 docs/source/markdown/links/*5 /nix/store/lzyyn5259bpnscn2pmk6j5hfwl3rldp8-podman-5.6.0/share/man/man5
install  -m 644 docs/build/man/podman-rootless.7 docs/build/man/podman-troubleshooting.7 /nix/store/lzyyn5259bpnscn2pmk6j5hfwl3rldp8-podman-5.6.0/share/man/man7
Running phase: fixupPhase
Moving /nix/store/lzyyn5259bpnscn2pmk6j5hfwl3rldp8-podman-5.6.0/share/man to /nix/store/j8y5zwmbk8whka0kj9xzbrrnrl6a8z6j-podman-5.6.0-man/share/man
checking for references to /private/tmp/nix-build-podman-5.6.0.drv-0/ in /nix/store/lzyyn5259bpnscn2pmk6j5hfwl3rldp8-podman-5.6.0...
patching script interpreter paths in /nix/store/lzyyn5259bpnscn2pmk6j5hfwl3rldp8-podman-5.6.0
stripping (with command strip and flags -S) in  /nix/store/lzyyn5259bpnscn2pmk6j5hfwl3rldp8-podman-5.6.0/libexec /nix/store/lzyyn5259bpnscn2pmk6j5hfwl3rldp8-podman-5.6.0/bin
checking for references to /private/tmp/nix-build-podman-5.6.0.drv-0/ in /nix/store/j8y5zwmbk8whka0kj9xzbrrnrl6a8z6j-podman-5.6.0-man...
gzipping man pages under /nix/store/j8y5zwmbk8whka0kj9xzbrrnrl6a8z6j-podman-5.6.0-man/share/man/
patching script interpreter paths in /nix/store/j8y5zwmbk8whka0kj9xzbrrnrl6a8z6j-podman-5.6.0-man
Running phase: installCheckPhase
Executing versionCheckPhase
Did not find version 5.6.0 in the output of the command /nix/store/lzyyn5259bpnscn2pmk6j5hfwl3rldp8-podman-5.6.0/bin/podman --version
cannot resolve /var/empty: lstat /private/var/empty: operation not permitted</pre>

---

Error logs: `aarch64-darwin`

podman
<pre>install  -d -m 755 /nix/store/cqvnqb06f8hc4yylprgkyax8dv9ay2wr-podman-5.6.0/share/man/man1
install  -d -m 755 /nix/store/cqvnqb06f8hc4yylprgkyax8dv9ay2wr-podman-5.6.0/share/man/man5
install  -d -m 755 /nix/store/cqvnqb06f8hc4yylprgkyax8dv9ay2wr-podman-5.6.0/share/man/man7
install  -m 644 docs/build/man/podman-artifact-add.1 docs/build/man/podman-artifact-extract.1 docs/build/man/podman-artifact-inspect.1 docs/build/man/podman-artifact-ls.1 docs/build/man/podman-artifact-pull.1 docs/build/man/podman-artifact-push.1 docs/build/man/podman-artifact-rm.1 docs/build/man/podman-artifact.1 docs/build/man/podman-attach.1 docs/build/man/podman-auto-update.1 docs/build/man/podman-build.1 docs/build/man/podman-commit.1 docs/build/man/podman-completion.1 docs/build/man/podman-compose.1 docs/build/man/podman-container-checkpoint.1 docs/build/man/podman-container-cleanup.1 docs/build/man/podman-container-clone.1 docs/build/man/podman-container-diff.1 docs/build/man/podman-container-exists.1 docs/build/man/podman-container-inspect.1 docs/build/man/podman-container-prune.1 docs/build/man/podman-container-restore.1 docs/build/man/podman-container-runlabel.1 docs/build/man/podman-container.1 docs/build/man/podman-cp.1 docs/build/man/podman-create.1 docs/build/man/podman-diff.1 docs/build/man/podman-events.1 docs/build/man/podman-exec.1 docs/build/man/podman-export.1 docs/build/man/podman-farm-build.1 docs/build/man/podman-farm-create.1 docs/build/man/podman-farm-list.1 docs/build/man/podman-farm-remove.1 docs/build/man/podman-farm-update.1 docs/build/man/podman-farm.1 docs/build/man/podman-generate-spec.1 docs/build/man/podman-generate-systemd.1 docs/build/man/podman-generate.1 docs/build/man/podman-healthcheck-run.1 docs/build/man/podman-healthcheck.1 docs/build/man/podman-history.1 docs/build/man/podman-image-diff.1 docs/build/man/podman-image-exists.1 docs/build/man/podman-image-inspect.1 docs/build/man/podman-image-mount.1 docs/build/man/podman-image-prune.1 docs/build/man/podman-image-scp.1 docs/build/man/podman-image-sign.1 docs/build/man/podman-image-tree.1 docs/build/man/podman-image-trust.1 docs/build/man/podman-image-unmount.1 docs/build/man/podman-image.1 docs/build/man/podman-images.1 docs/build/man/podman-import.1 docs/build/man/podman-info.1 docs/build/man/podman-init.1 docs/build/man/podman-inspect.1 docs/build/man/podman-kill.1 docs/build/man/podman-kube-apply.1 docs/build/man/podman-kube-down.1 docs/build/man/podman-kube-generate.1 docs/build/man/podman-kube-play.1 docs/build/man/podman-kube.1 docs/build/man/podman-load.1 docs/build/man/podman-login.1 docs/build/man/podman-logout.1 docs/build/man/podman-logs.1 docs/build/man/podman-machine-cp.1 docs/build/man/podman-machine-info.1 docs/build/man/podman-machine-init.1 docs/build/man/podman-machine-inspect.1 docs/build/man/podman-machine-list.1 docs/build/man/podman-machine-os-apply.1 docs/build/man/podman-machine-os.1 docs/build/man/podman-machine-reset.1 docs/build/man/podman-machine-rm.1 docs/build/man/podman-machine-set.1 docs/build/man/podman-machine-ssh.1 docs/build/man/podman-machine-start.1 docs/build/man/podman-machine-stop.1 docs/build/man/podman-machine.1 docs/build/man/podman-manifest-add.1 docs/build/man/podman-manifest-annotate.1 docs/build/man/podman-manifest-create.1 docs/build/man/podman-manifest-exists.1 docs/build/man/podman-manifest-inspect.1 docs/build/man/podman-manifest-push.1 docs/build/man/podman-manifest-remove.1 docs/build/man/podman-manifest-rm.1 docs/build/man/podman-manifest.1 docs/build/man/podman-mount.1 docs/build/man/podman-network-connect.1 docs/build/man/podman-network-create.1 docs/build/man/podman-network-disconnect.1 docs/build/man/podman-network-exists.1 docs/build/man/podman-network-inspect.1 docs/build/man/podman-network-ls.1 docs/build/man/podman-network-prune.1 docs/build/man/podman-network-reload.1 docs/build/man/podman-network-rm.1 docs/build/man/podman-network-update.1 docs/build/man/podman-network.1 docs/build/man/podman-pause.1 docs/build/man/podman-pod-clone.1 docs/build/man/podman-pod-create.1 docs/build/man/podman-pod-exists.1 docs/build/man/podman-pod-inspect.1 docs/build/man/podman-pod-kill.1 docs/build/man/podman-pod-logs.1 docs/build/man/podman-pod-pause.1 docs/build/man/podman-pod-prune.1 docs/build/man/podman-pod-ps.1 docs/build/man/podman-pod-restart.1 docs/build/man/podman-pod-rm.1 docs/build/man/podman-pod-start.1 docs/build/man/podman-pod-stats.1 docs/build/man/podman-pod-stop.1 docs/build/man/podman-pod-top.1 docs/build/man/podman-pod-unpause.1 docs/build/man/podman-pod.1 docs/build/man/podman-port.1 docs/build/man/podman-ps.1 docs/build/man/podman-pull.1 docs/build/man/podman-push.1 docs/build/man/podman-quadlet-install.1 docs/build/man/podman-quadlet-list.1 docs/build/man/podman-quadlet-print.1 docs/build/man/podman-quadlet-rm.1 docs/build/man/podman-quadlet.1 docs/build/man/podman-remote.1 docs/build/man/podman-rename.1 docs/build/man/podman-restart.1 docs/build/man/podman-rm.1 docs/build/man/podman-rmi.1 docs/build/man/podman-run.1 docs/build/man/podman-save.1 docs/build/man/podman-search.1 docs/build/man/podman-secret-create.1 docs/build/man/podman-secret-exists.1 docs/build/man/podman-secret-inspect.1 docs/build/man/podman-secret-ls.1 docs/build/man/podman-secret-rm.1 docs/build/man/podman-secret.1 docs/build/man/podman-start.1 docs/build/man/podman-stats.1 docs/build/man/podman-stop.1 docs/build/man/podman-system-check.1 docs/build/man/podman-system-connection-add.1 docs/build/man/podman-system-connection-default.1 docs/build/man/podman-system-connection-list.1 docs/build/man/podman-system-connection-remove.1 docs/build/man/podman-system-connection-rename.1 docs/build/man/podman-system-connection.1 docs/build/man/podman-system-df.1 docs/build/man/podman-system-migrate.1 docs/build/man/podman-system-prune.1 docs/build/man/podman-system-renumber.1 docs/build/man/podman-system-reset.1 docs/build/man/podman-system-service.1 docs/build/man/podman-system.1 docs/build/man/podman-tag.1 docs/build/man/podman-top.1 docs/build/man/podman-unmount.1 docs/build/man/podman-unpause.1 docs/build/man/podman-unshare.1 docs/build/man/podman-untag.1 docs/build/man/podman-update.1 docs/build/man/podman-version.1 docs/build/man/podman-volume-create.1 docs/build/man/podman-volume-exists.1 docs/build/man/podman-volume-export.1 docs/build/man/podman-volume-import.1 docs/build/man/podman-volume-inspect.1 docs/build/man/podman-volume-ls.1 docs/build/man/podman-volume-mount.1 docs/build/man/podman-volume-prune.1 docs/build/man/podman-volume-reload.1 docs/build/man/podman-volume-rm.1 docs/build/man/podman-volume-unmount.1 docs/build/man/podman-volume.1 docs/build/man/podman-wait.1 docs/build/man/podman.1 docs/build/man/podmansh.1 /nix/store/cqvnqb06f8hc4yylprgkyax8dv9ay2wr-podman-5.6.0/share/man/man1
install  -m 644 docs/source/markdown/links/*1 /nix/store/cqvnqb06f8hc4yylprgkyax8dv9ay2wr-podman-5.6.0/share/man/man1
install  -m 644 docs/build/man/podman-systemd.unit.5 /nix/store/cqvnqb06f8hc4yylprgkyax8dv9ay2wr-podman-5.6.0/share/man/man5
install  -m 644 docs/source/markdown/links/*5 /nix/store/cqvnqb06f8hc4yylprgkyax8dv9ay2wr-podman-5.6.0/share/man/man5
install  -m 644 docs/build/man/podman-rootless.7 docs/build/man/podman-troubleshooting.7 /nix/store/cqvnqb06f8hc4yylprgkyax8dv9ay2wr-podman-5.6.0/share/man/man7
Running phase: fixupPhase
Moving /nix/store/cqvnqb06f8hc4yylprgkyax8dv9ay2wr-podman-5.6.0/share/man to /nix/store/v7cy61xbq32cydiiv327kn6vdb5fx5lj-podman-5.6.0-man/share/man
checking for references to /nix/var/nix/builds/nix-build-podman-5.6.0.drv-0/b/ in /nix/store/cqvnqb06f8hc4yylprgkyax8dv9ay2wr-podman-5.6.0...
patching script interpreter paths in /nix/store/cqvnqb06f8hc4yylprgkyax8dv9ay2wr-podman-5.6.0
stripping (with command strip and flags -S) in  /nix/store/cqvnqb06f8hc4yylprgkyax8dv9ay2wr-podman-5.6.0/libexec /nix/store/cqvnqb06f8hc4yylprgkyax8dv9ay2wr-podman-5.6.0/bin
checking for references to /nix/var/nix/builds/nix-build-podman-5.6.0.drv-0/b/ in /nix/store/v7cy61xbq32cydiiv327kn6vdb5fx5lj-podman-5.6.0-man...
gzipping man pages under /nix/store/v7cy61xbq32cydiiv327kn6vdb5fx5lj-podman-5.6.0-man/share/man/
patching script interpreter paths in /nix/store/v7cy61xbq32cydiiv327kn6vdb5fx5lj-podman-5.6.0-man
Running phase: installCheckPhase
Executing versionCheckPhase
Did not find version 5.6.0 in the output of the command /nix/store/cqvnqb06f8hc4yylprgkyax8dv9ay2wr-podman-5.6.0/bin/podman --version
stat /private/var/empty/.config: no such file or directory</pre>

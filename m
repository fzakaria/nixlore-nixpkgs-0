From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] docker_29: init at 29.1.2, docker_28: 28.5.1 -> 28.5.2, docker: default to docker_29
Date: Mon, 08 Dec 2025 15:53:54 +0000
Message-ID: <469004.c3627656768@nixpkgs.nixlore.dev>
In-Reply-To: <469004@nixpkgs.nixlore.dev>
References: <469004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469004#issuecomment-3627656768
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 469004`
Commit: `6ff3098d3b2091db6c33ba441614b2098434b979`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.devShellTools.nixos

  :white_check_mark: 22 packages built:

- airlift
- airlift.dist
- charliecloud
- copacetic
- devcontainer
- docker (docker_29)
- docker-client
- docker-gc
- docker-language-server
- docker-sbom
- docker-vackup
- docker_25
- docker_28
- fn-cli
- gefyra
- pipework
- python312Packages.jupyter-repo2docker
- python312Packages.jupyter-repo2docker.dist
- python313Packages.jupyter-repo2docker
- python313Packages.jupyter-repo2docker.dist
- tarsum
- wrkflw

---

Error logs: `x86_64-linux`

tests.devShellTools.nixos
<pre>docker # [  324.569227] dockerd[875]: time=&quot;2025-12-08T15:53:53.372843579Z&quot; level=error msg=&quot;Error saving dying container to disk: invalid output path: stat /var/lib/docker/containers/de887d10255ef25283ad3f384b0a3a4588572bb4e5c1d4a889a9bccf6579d13d: no such file or directory&quot;
docker # [  324.573356] dockerd[875]: time=&quot;2025-12-08T15:53:53.377023998Z&quot; level=error msg=&quot;Handler for POST /v1.52/containers/create returned error: apply layer error for \&quot;\&quot;: failed to prepare extraction snapshot \&quot;extract-367727286-3m1j sha256:775f6077b7121e2879ea7c0568a68e6b07568bcd75462c03c21cb2d213ff40a7\&quot;: failed to create prepare snapshot dir: failed to create temp dir: mkdir /var/lib/docker/containerd/daemon/io.containerd.snapshotter.v1.overlayfs/snapshots/new-1536199954: no space left on device&quot;
docker # docker: Error response from daemon: apply layer error for &quot;&quot;: failed to prepare extraction snapshot &quot;extract-367727286-3m1j sha256:775f6077b7121e2879ea7c0568a68e6b07568bcd75462c03c21cb2d213ff40a7&quot;: failed to create prepare snapshot dir: failed to create temp dir: mkdir /var/lib/docker/containerd/daemon/io.containerd.snapshotter.v1.overlayfs/snapshots/new-1536199954: no space left on device
docker #
docker # Run &#x27;docker run --help&#x27; for more information
docker: output:
!!! Test &quot;buildNixShellImage: can build derivations&quot; failed with error: &quot;command `docker run --rm -it nix-shell-build-derivation` failed (exit code 125)&quot;
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 58, in &lt;module&gt;
!!!     docker.succeed(
!!!
!!! RequestedAssertionFailed: command `docker run --rm -it nix-shell-build-derivation` failed (exit code 125)
cleanup
kill machine (pid 9)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill vlan (pid 7)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Caught signal 15, cleaning up and exiting
(finished: cleanup, in 0.00 seconds)</pre>

From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] containerd: 2.1.3 -> 2.1.4
Date: Wed, 06 Aug 2025 13:48:07 +0000
Message-ID: <431432.r3092678237@nixpkgs.nixlore.dev>
In-Reply-To: <431432@nixpkgs.nixlore.dev>
References: <431432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431432#pullrequestreview-3092678237
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```console
$ nix build --no-link --print-out-paths -f nixpkgs/ containerd.tests
/nix/store/hb8qfamfr9r1lkkg3xij2sr0hhq4djgg-kubectl-1.33.3-man
/nix/store/v74vm1g24p0x6m2nk3zzq3c0v99ndnad-kubectl-1.33.3
/nix/store/4qq5sia2q6f8j7pxxi345kq04rkp3csx-containerd-aarch64-unknown-linux-gnu-2.1.4
/nix/store/i5dnlhvp0lih2k8c56d2s50wrbmvnk0m-vm-test-run-kubernetes-rbac-multinode
/nix/store/hlga5j1zrw5v9m09sjswysz43rhzyqii-vm-test-run-kubernetes-rbac-singlenode
/nix/store/1yv0ijycch8qyk6wm9rq9zzalgqzj8jx-vm-test-run-docker
/nix/store/hb7kcbqjjzclzdvp2wllmd0w3psqw2h8-vm-test-run-kubernetes-dns-singlenode
/nix/store/s1xq32y4pjk29265nbj0k48l4yg13m94-vm-test-run-kubernetes-dns-multinode
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 431432`
Commit: `655b0aaa8759ed1ab56b0dc6e7b0797126e4f7c4`

---
### `x86_64-linux`

  :white_check_mark: 25 packages built:

- airlift
- airlift.dist
- charliecloud
- containerd
- containerd.doc
- containerd.man
- devcontainer
- docker (docker_27)
- docker-gc
- docker-language-server
- docker-sbom
- docker-vackup
- docker_25
- docker_26
- docker_28
- flintlock
- fn-cli
- nomad-driver-containerd
- pipework
- python312Packages.jupyter-repo2docker
- python312Packages.jupyter-repo2docker.dist
- python313Packages.jupyter-repo2docker
- python313Packages.jupyter-repo2docker.dist
- tests.devShellTools.nixos
- wrkflw

Reviewed-by: getchoo <getchoo@users.noreply.github.com>

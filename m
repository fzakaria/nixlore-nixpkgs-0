From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sshfs: 2025.11.0 -> 2026.8.0
Date: Fri, 23 Oct 2026 12:15:26 +0000
Message-ID: <552052.c6364642710@nixpkgs.nixlore.dev>
In-Reply-To: <552052@nixpkgs.nixlore.dev>
References: <552052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552052#issuecomment-6364642710
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 552052`
Commit: [`f81be0eea8ac959c539be4000a80cc826333ac9b`](https://github.com/NixOS/nixpkgs/commit/f81be0eea8ac959c539be4000a80cc826333ac9b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f81be0eea8ac959c539be4000a80cc826333ac9b..pull/552052/head))
Merge: [`1f89289c3771cc043c7e61e514a01fa9472760bc`](https://github.com/NixOS/nixpkgs/commit/1f89289c3771cc043c7e61e514a01fa9472760bc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39951370065/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zl62kx2wb6pbi8zqj6qi4m29x4n9pw5i-python3.14-sshfs-2026.8.0-dist \
  /nix/store/jvcdpiy41kwf2gxavl7j1zrx3185a6pb-python3.14-dvc-3.67.1 \
  /nix/store/ypp3izmhh513jsag82bhh0y3mv428ab4-python3.13-dvc-ssh-4.3.0-dist \
  /nix/store/mqbfmf23c2zxldnfzh759wx5855fs0mm-python3.14-dvc-ssh-4.3.0 \
  /nix/store/2dnl30msilq1f1qp0ppzjxiz9k9aynyb-python3.14-dvc-3.67.1-dist \
  /nix/store/0qd92731mkn9syxml7mmxm371qn5nm3x-python3.13-sshfs-2026.8.0-dist \
  /nix/store/vw91q54p0y7szvhgpsjwl0fq73manwqm-python3.14-dvc-ssh-4.3.0-dist \
  /nix/store/1mc3kkn9nl6wkvpgcnzvhs8ycxljx2nx-python3.13-dvc-ssh-4.3.0 \
  /nix/store/0nwd7390pkyrl8m1rcyxn5vffb7gs83y-python3.13-sshfs-2026.8.0 \
  /nix/store/6lpmb0a5h67z2znk2b6ylfgzcnhxngp1-python3.14-sshfs-2026.8.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1lylib2rp2hkb8j1wp37s3bifl9hd77g-python3.13-dvc-ssh-4.3.0-dist \
  /nix/store/rc381g780g8rk6qa7al1vpij06nsx162-python3.14-dvc-3.67.1 \
  /nix/store/67lhqpzx1bsd1yvw3df0j9ml4190bpb8-python3.14-dvc-ssh-4.3.0 \
  /nix/store/llwwjkm7mlmwm0jp48gw589n5dkn6h9s-python3.14-sshfs-2026.8.0 \
  /nix/store/mwxv4br5zcnh4wfbdyh45jr1nj90m6dy-python3.13-dvc-ssh-4.3.0 \
  /nix/store/1z9bdx72gh7c048l9irsyhbh033bp0lh-python3.13-sshfs-2026.8.0 \
  /nix/store/k832w4p436p37l6hnak53nagp1nsmfbb-python3.13-sshfs-2026.8.0-dist \
  /nix/store/fv7g40y7ni08rsxggwdrlqr0bps24iln-python3.14-sshfs-2026.8.0-dist \
  /nix/store/3jpkq16r56zf0fxscm4pwb804v1b4rzh-python3.14-dvc-ssh-4.3.0-dist \
  /nix/store/b7raqmx1vxx2cr7fifp0rdmrs5nr7459-python3.14-dvc-3.67.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5xspyipjqg5rxnr1zkq029rxkiwkyrx6-python3.14-dvc-ssh-4.3.0-dist \
  /nix/store/13wda9gg4dc4rkh88j0dqa0ypfpkvdkr-python3.14-dvc-3.67.1-dist \
  /nix/store/fl0q1bd9xlalmpawsgkpnrznk7mapwcv-python3.14-sshfs-2026.8.0-dist \
  /nix/store/yvrw6rqpp6lqvygdgxaml0nkks40nd05-python3.14-sshfs-2026.8.0 \
  /nix/store/fygysjsi0bvzllqli9p4hfl3mz2hrk54-python3.14-dvc-ssh-4.3.0 \
  /nix/store/vi63x82ypbjxz8qbia48id6j3dh0fm1x-python3.13-sshfs-2026.8.0-dist \
  /nix/store/rdqvwrmjrkdj9dmlvgb0ihqg8k7dvqs3-python3.13-dvc-ssh-4.3.0 \
  /nix/store/1h3qs2xwyh8pghg4pil80vq6dvwg6hvx-python3.13-sshfs-2026.8.0 \
  /nix/store/53ipvfpsaldlqrjxpl1k4ccrzbfj5cn2-python3.13-dvc-ssh-4.3.0-dist \
  /nix/store/ff753y5asc6kbc436h3q7p71niff0mnd-python3.14-dvc-3.67.1
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.sshfs
- python313Packages.dvc-ssh
- python314Packages.sshfs
- python314Packages.dvc-ssh
- dvc-with-remotes

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.sshfs
- python313Packages.dvc-ssh
- python314Packages.dvc-ssh
- python314Packages.sshfs
- dvc-with-remotes

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- dvc-with-remotes
- python313Packages.dvc-ssh
- python313Packages.sshfs
- python314Packages.dvc-ssh
- python314Packages.sshfs

From: "wrmilling" <wrmilling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k3s_1_34: init at 1.34.1+k3s1
Date: Mon, 13 Oct 2025 19:39:52 +0000
Message-ID: <451748.r3332827329@nixpkgs.nixlore.dev>
In-Reply-To: <451748@nixpkgs.nixlore.dev>
References: <451748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451748#pullrequestreview-3332827329
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, makes sense on the next-release notes.

Tests Run:
```
/nix/store/8whhw2s100vbwb97q5yfgbm96ws61g85-vm-test-run-k3s-1.34.1+k3s1-airgap-images
/nix/store/jwfkdaliai60aqlk5wgc2i87526p5d8a-vm-test-run-k3s-1.34.1+k3s1-auto-deploy
/nix/store/c9vd37k0v1l1cf4xli3l8n745ah7mwzq-vm-test-run-k3s-1.34.1+k3s1-auto-deploy-helm
/nix/store/cw8qg38svqzi081qmzq61zbs06naza68-vm-test-run-k3s-1.34.1+k3s1-containerd-config
/nix/store/5cdv94jz8g6m8icj023icbncr7bdx05c-vm-test-run-k3s-1.34.1+k3s1-etcd
/nix/store/xwlg0waamkbmhw3qliga6qlf0zmg14ly-vm-test-run-k3s-1.34.1+k3s1-kubelet-config
/nix/store/mlnv9hp3rdbdlswjilq4rdf0vagxsygs-vm-test-run-k3s-1.34.1+k3s1-multi-node
/nix/store/c231f6f73p783lhcl23rg63knpcc66r4-vm-test-run-k3s-1.34.1+k3s1-single-node
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 451748`
Commit: `d3b416da7f44bc0379482163640200e677ab7517`

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- k3s (k3s_1_33)
- k3s_1_31
- k3s_1_32
- k3s_1_34

Reviewed-by: wrmilling <wrmilling@users.noreply.github.com>

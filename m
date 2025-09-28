From: "wrmilling" <wrmilling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s_1_31: 1.31.12+k3s1 -> 1.31.13+k3s1
Date: Sun, 28 Sep 2025 15:42:08 +0000
Message-ID: <446781.r3277075034@nixpkgs.nixlore.dev>
In-Reply-To: <446781@nixpkgs.nixlore.dev>
References: <446781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446781#pullrequestreview-3277075034
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Tests run:
```
/nix/store/isc34l4807wr7f8xnz1frjmihjq3szrv-vm-test-run-k3s-1.31.13+k3s1-airgap-images
/nix/store/41znpwsvq2jaqffx61nv1ip0halkqh0b-vm-test-run-k3s-1.31.13+k3s1-auto-deploy
/nix/store/xjhqrwvza56g3zb8wlyi4kn02h8rl92h-vm-test-run-k3s-1.31.13+k3s1-auto-deploy-helm
/nix/store/79k3yxlacc1pjb7rr0lfq4302m85pqsf-vm-test-run-k3s-1.31.13+k3s1-containerd-config
/nix/store/i53bnplymp4jj20vsss7p4svg97gr0j8-vm-test-run-k3s-1.31.13+k3s1-etcd
/nix/store/nvh3vlgsvnl8cj7wf7i9r56gr052ayz4-vm-test-run-k3s-1.31.13+k3s1-kubelet-config
/nix/store/l9hvcz40g1cd07ilmbdaq3qj3sh5p38i-vm-test-run-k3s-1.31.13+k3s1-multi-node
/nix/store/cm1lr3c7kdw6980nrc96x6hlzmn32fg9-vm-test-run-k3s-1.31.13+k3s1-single-node
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 446781`
Commit: `a50b00e190c344b36d59d66db9c24a8db9211bbc`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- k3s_1_31

Reviewed-by: wrmilling <wrmilling@users.noreply.github.com>

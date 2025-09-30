From: "wrmilling" <wrmilling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s_1_32: 1.32.8+k3s1 -> 1.32.9+k3s1
Date: Tue, 30 Sep 2025 14:21:17 +0000
Message-ID: <445886.r3285197026@nixpkgs.nixlore.dev>
In-Reply-To: <445886@nixpkgs.nixlore.dev>
References: <445886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445886#pullrequestreview-3285197026
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Tests run:
```
/nix/store/kx7rwakln2wg332dvjnc1i2gp2fjc6fh-vm-test-run-k3s-1.32.9+k3s1-airgap-images
/nix/store/3vajkfwrcaylx6a2xkwqpidbpqzl4gzs-vm-test-run-k3s-1.32.9+k3s1-auto-deploy
/nix/store/q2al2zy9s9ggz9vg573qcdba6ymmcdmf-vm-test-run-k3s-1.32.9+k3s1-auto-deploy-helm
/nix/store/jy4krwmmcf57ify1500vdn76yfr49wl8-vm-test-run-k3s-1.32.9+k3s1-containerd-config
/nix/store/1dx489gjwgjkhl0wk1px29rx3b04ldw0-vm-test-run-k3s-1.32.9+k3s1-etcd
/nix/store/9kk16ibvim8dqmingbfy02n6pp3vc1im-vm-test-run-k3s-1.32.9+k3s1-kubelet-config
/nix/store/zci8w804lmir3dbd8wdyyazk2w69341y-vm-test-run-k3s-1.32.9+k3s1-multi-node
/nix/store/9bibjwgn8lhzq439izv5db9n2cl4qw7x-vm-test-run-k3s-1.32.9+k3s1-single-node
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 445886`
Commit: `322817a3cb518a1a3f3eca120b350e4de5091f72`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- k3s_1_32

Reviewed-by: wrmilling <wrmilling@users.noreply.github.com>

From: "wrmilling" <wrmilling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: 1.33.4+k3s1 -> 1.33.5+k3s1
Date: Tue, 30 Sep 2025 13:51:16 +0000
Message-ID: <447102.r3284972545@nixpkgs.nixlore.dev>
In-Reply-To: <447102@nixpkgs.nixlore.dev>
References: <447102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447102#pullrequestreview-3284972545
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Tests run:
```
/nix/store/j7zf3ksy64fcw20hfgahprjsb0v4hkn8-vm-test-run-k3s-1.33.5+k3s1-airgap-images
/nix/store/3ymp4m45s6gz6mgnd2v7ai0vf0qwy92r-vm-test-run-k3s-1.33.5+k3s1-auto-deploy
/nix/store/az6mi3mzm53fss3wc0iaww34pw4irpl1-vm-test-run-k3s-1.33.5+k3s1-auto-deploy-helm
/nix/store/fjrap5rlnn5z650aiakc42wds0gsmx9q-vm-test-run-k3s-1.33.5+k3s1-containerd-config
/nix/store/0cqdm063wnbg3i6irw499prnng29wjhr-vm-test-run-k3s-1.33.5+k3s1-etcd
/nix/store/2w547j0k5j86fdxy1gzq98lsj4qjl1b0-vm-test-run-k3s-1.33.5+k3s1-kubelet-config
/nix/store/w279jg0d64hhnkbsc11skjvn4isr6lwk-vm-test-run-k3s-1.33.5+k3s1-multi-node
/nix/store/fgpmsjbswg8nvcz171k4rbh45i1r4ck2-vm-test-run-k3s-1.33.5+k3s1-single-node
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 447102`
Commit: `18ac45ab7c69bf0eb408f7c2e3b584525e6bf104`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- k3s (k3s_1_33)

Reviewed-by: wrmilling <wrmilling@users.noreply.github.com>

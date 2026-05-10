From: "wrmilling" <wrmilling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s_1_36: init at 1.36.0+k3s1
Date: Sun, 10 May 2026 14:08:15 +0000
Message-ID: <517968.r4259458510@nixpkgs.nixlore.dev>
In-Reply-To: <517968@nixpkgs.nixlore.dev>
References: <517968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517968#pullrequestreview-4259458510
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Outside of nixpkgs-vet, the builds look good to me:

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 517968`
Commit: `9a1fd7206a60245126c3c417994e4f9168949c86`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- k3s_1_36

x86_64-linux passing tests:
```
/nix/store/gwvf60y51bz8va3zpwk0msfqz4zhzlld-vm-test-run-k3s-1.36.0+k3s1-auto-deploy
/nix/store/k7c9gq8l4jrzy4szxn89s6hhmlir19jm-vm-test-run-k3s-1.36.0+k3s1-configuration
/nix/store/14p68r46jvxxysgh44iwp92bcbyjbdl4-vm-test-run-k3s-1.36.0+k3s1-etcd
/nix/store/yn249cv7naia9k7mrv8ql4nj9y693bps-vm-test-run-k3s-1.36.0+k3s1-multi-node
/nix/store/sm35wkrf5m9bzcqv8zfa8rn7r63108zy-vm-test-run-k3s-1.36.0+k3s1-single-node
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 517968`
Commit: `9a1fd7206a60245126c3c417994e4f9168949c86`

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- k3s_1_36
- tests.config-nix-unit

Reviewed-by: wrmilling <wrmilling@users.noreply.github.com>

From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clingo: 5.8.1 -> 5.8.2
Date: Fri, 23 Oct 2026 11:54:19 +0000
Message-ID: <552681.c6364270271@nixpkgs.nixlore.dev>
In-Reply-To: <552681@nixpkgs.nixlore.dev>
References: <552681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552681#issuecomment-6364270271
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 552681`
Commit: [`4507b69d1f479aa5c792920be8d2721d82e9e2bd`](https://github.com/NixOS/nixpkgs/commit/4507b69d1f479aa5c792920be8d2721d82e9e2bd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4507b69d1f479aa5c792920be8d2721d82e9e2bd..pull/552681/head))
Merge: [`a72b0c9c414f2c49ad7843702c11ef45e726fcef`](https://github.com/NixOS/nixpkgs/commit/a72b0c9c414f2c49ad7843702c11ef45e726fcef)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39947547082/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/25sds1v5gyb45jx6dzwgs679yk5jxz7i-clingo-5.8.2 \
  /nix/store/1bkz656ghcpdpsdnsdfh6kmzdrnc54kl-clingcon-5.2.1 \
  /nix/store/pm6dig48qml7rsx8sf530bg5y8m4rllv-clingo-5.8.2 \
  /nix/store/7knws03798frwk5ji6y34dna78yb8mqr-clingo-5.8.2 \
  /nix/store/14anwzbsvzq6bisg9aybxk28vklc99y8-aspcud-1.9.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b22scnzxgvhd9xbx5kypa787dly69zap-aspcud-1.9.6 \
  /nix/store/1jaj4hr358ah3qbzaqhllr0qf0qr5cbz-clingo-5.8.2 \
  /nix/store/jfnvqdgjl96nvwkpzfk1v6awyn5zmjl7-clingo-5.8.2 \
  /nix/store/4k9c8rh2hzx8l8yqkn687x67x96n5a5c-clingo-5.8.2 \
  /nix/store/73l41j0nzryxn25jvrk45xx1vf79ddfq-clingcon-5.2.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j435j21j42ibibgac61sciv7vbyjkkb5-clingcon-5.2.1 \
  /nix/store/q7c3401l33w1j08khvhyjirihpwijjf4-aspcud-1.9.6 \
  /nix/store/bpj8xkxhwv3fivvapy5r0mczb5lm4lvq-clingo-5.8.2 \
  /nix/store/h6pssqlzygw91hj4gd4kcpir6jrmsw2s-clingo-5.8.2 \
  /nix/store/chaj2dmi28k1dwjl5daaqw36gp7627x1-clingo-5.8.2
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- aspcud
- clingo
- clingcon
- python313Packages.clingo
- python314Packages.clingo

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- aspcud
- clingcon
- clingo
- python314Packages.clingo
- python313Packages.clingo

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- aspcud
- clingcon
- clingo
- python313Packages.clingo
- python314Packages.clingo

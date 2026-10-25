From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rusty-psn-gui: 0.6.0 -> 0.7.1
Date: Sun, 25 Oct 2026 02:12:08 +0000
Message-ID: <576077.c6392320443@nixpkgs.nixlore.dev>
In-Reply-To: <576077@nixpkgs.nixlore.dev>
References: <576077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576077#issuecomment-6392320443
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576077`
Commit: [`b2cc6afe0235aadc26f12977703f46d2bbbc9ec5`](https://github.com/NixOS/nixpkgs/commit/b2cc6afe0235aadc26f12977703f46d2bbbc9ec5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b2cc6afe0235aadc26f12977703f46d2bbbc9ec5..pull/576077/head))
Merge: [`74f954a344897eef5ee0062dac474b40a5a67f48`](https://github.com/NixOS/nixpkgs/commit/74f954a344897eef5ee0062dac474b40a5a67f48)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40152776531/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ahv4b53dglx08n2d8crvjfb525xmad05-rusty-psn-0.7.0 \
  /nix/store/hyrd7f13ir1nyffpcxa5i9yjbr76vnir-rusty-psn-0.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- rusty-psn
- rusty-psn-gui

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

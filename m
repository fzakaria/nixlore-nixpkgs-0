From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiomealie: 2.1.3 -> 2.1.5
Date: Wed, 11 Nov 2026 14:01:53 +0000
Message-ID: <584826.c6797876123@nixpkgs.nixlore.dev>
In-Reply-To: <584826@nixpkgs.nixlore.dev>
References: <584826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584826#issuecomment-6797876123
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 584826`
Commit: [`767fc7b79166e005b22757bf0794f3e80af40144`](https://github.com/NixOS/nixpkgs/commit/767fc7b79166e005b22757bf0794f3e80af40144) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/767fc7b79166e005b22757bf0794f3e80af40144..pull/584826/head))
Merge: [`b090e39cf88423a6a0089efe9f30faa1801149f2`](https://github.com/NixOS/nixpkgs/commit/b090e39cf88423a6a0089efe9f30faa1801149f2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43032885569/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x5kpfmnz0jjav1d1vhjbcyvg7pgrnw7m-python3.14-aiomealie-2.1.4-dist \
  /nix/store/zih7hr7bzn32j7mc0bg6j8jfwrq0sjkd-python3.13-aiomealie-2.1.4-dist \
  /nix/store/vr0cqscfcx9b6pisg5fy5s1hy4fvgz31-python3.14-aiomealie-2.1.4 \
  /nix/store/1b6b84dndilvgxryk38q993jh7dvn4p1-python3.13-aiomealie-2.1.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3plpx4yarqabqrdvdsjjxj70idjlza1n-python3.13-aiomealie-2.1.4-dist \
  /nix/store/kkpga3f2l7j0yfq069a32hwj29li7gjq-python3.14-aiomealie-2.1.4 \
  /nix/store/zdhj718ppzrlr0gccw22wal7scmfd812-python3.13-aiomealie-2.1.4 \
  /nix/store/fi5h9cm6kqgarzs5i8grrqw20lk3skws-python3.14-aiomealie-2.1.4-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.mealie

  :white_check_mark: 2 packages built:

- python313Packages.aiomealie
- python314Packages.aiomealie

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.mealie

  :white_check_mark: 2 packages built:

- python313Packages.aiomealie
- python314Packages.aiomealie

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.aiomealie
- python314Packages.aiomealie

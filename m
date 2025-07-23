From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jenkins: 2.504.3 -> 2.516.1
Date: Wed, 23 Jul 2025 17:33:01 +0000
Message-ID: <427811.c3109519898@nixpkgs.nixlore.dev>
In-Reply-To: <427811@nixpkgs.nixlore.dev>
References: <427811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427811#issuecomment-3109519898
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 427811`

Logs: https://github.com/jonhermansen/nixpkgs-review-gha/actions/runs/16477524478

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-427811-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/wvwwfc0n30kjhidhvxv5vi5q4krav7p7-jenkins-2.516.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-427811-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/b4xvk1vb2rjdc7i1hw1p8kravsjh8xn4-jenkins-2.516.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-427811-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/i6jhwl25kkd64bxfwzdvi6f5vrlpsqhg-jenkins-2.516.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-427811-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/2cxxgxskcv3xq03yzzc1qs12iw0jqq2p-jenkins-2.516.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jenkins

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- jenkins

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- jenkins

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- jenkins

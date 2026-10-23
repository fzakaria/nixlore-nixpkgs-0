From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildkite-cli: 3.54.2 -> 3.56.0
Date: Fri, 23 Oct 2026 08:54:36 +0000
Message-ID: <554507.c6361228021@nixpkgs.nixlore.dev>
In-Reply-To: <554507@nixpkgs.nixlore.dev>
References: <554507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554507#issuecomment-6361228021
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 554507`
Commit: [`daca5b2edf89050479429c54a51879982f559095`](https://github.com/NixOS/nixpkgs/commit/daca5b2edf89050479429c54a51879982f559095) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/daca5b2edf89050479429c54a51879982f559095..pull/554507/head))
Merge: [`a751a3dc68e92bd49e0603152115b79136b8166a`](https://github.com/NixOS/nixpkgs/commit/a751a3dc68e92bd49e0603152115b79136b8166a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39925651250/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5czsi2575lp0dyj034vbvnnyazjg51zg-buildkite-cli-3.56.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rnx8avkiv17qs2lv7h82670wa8z84gwq-buildkite-cli-3.56.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jiz1x76dz6ri1bapxjswfgwh7wlwqhhc-buildkite-cli-3.56.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- buildkite-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- buildkite-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- buildkite-cli

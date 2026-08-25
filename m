From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bettbox: init at 1.20.3
Date: Tue, 25 Aug 2026 11:06:03 +0000
Message-ID: <555131.c5409465162@nixpkgs.nixlore.dev>
In-Reply-To: <555131@nixpkgs.nixlore.dev>
References: <555131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555131#issuecomment-5409465162
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 555131`
Commit: [`c6bd63593e5b9d28c8510f65c70f2e1bb3cb8e7d`](https://github.com/NixOS/nixpkgs/commit/c6bd63593e5b9d28c8510f65c70f2e1bb3cb8e7d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c6bd63593e5b9d28c8510f65c70f2e1bb3cb8e7d..pull/555131/head))
Merge: [`1711c620fbd63554dc6841968eb70919beb08a0a`](https://github.com/NixOS/nixpkgs/commit/1711c620fbd63554dc6841968eb70919beb08a0a)

Triggered by @chillcicada (116548943)
Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/32839791675/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/hf4zz718nsk0qckwmp139bghi7021ay1-bettbox-1.18.10 \
  /nix/store/k1b2pl2j28jlqpjwi56y83r246fhhsnk-bettbox-1.18.10-debug \
  /nix/store/j1v2l3s1q5swr7cpjc32807802mjn5vr-bettbox-1.18.10-pubcache
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/wjz2qfygmxsprs58z7cxprnf3ywmnf0d-bettbox-1.18.10 \
  /nix/store/5wwyyzwxcprvqcwbgsqn5hcwryg8c5vj-bettbox-1.18.10-debug \
  /nix/store/9k4r0spyaj4vqcab3lkr5ljgww7a8k20-bettbox-1.18.10-pubcache
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- bettbox

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- bettbox

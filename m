From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipeline: 4.1.1 -> 4.1.3
Date: Fri, 27 Nov 2026 22:39:37 +0000
Message-ID: <594102.c7229511879@nixpkgs.nixlore.dev>
In-Reply-To: <594102@nixpkgs.nixlore.dev>
References: <594102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594102#issuecomment-7229511879
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594102`
Commit: [`a080031489b65dd095d00f76bb759049c2fea881`](https://github.com/NixOS/nixpkgs/commit/a080031489b65dd095d00f76bb759049c2fea881) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a080031489b65dd095d00f76bb759049c2fea881..pull/594102/head))
Merge: [`eddc80944d4c481e30d6ece3aea8038ef00c4586`](https://github.com/NixOS/nixpkgs/commit/eddc80944d4c481e30d6ece3aea8038ef00c4586)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46077321705/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gcnl0jyi76kw9fyikrxzk2fbw5r3jrq2-pipeline-4.1.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8y0k0x8xxx5b6l0pwyvflp3rgq720zhz-pipeline-4.1.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pipeline

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pipeline

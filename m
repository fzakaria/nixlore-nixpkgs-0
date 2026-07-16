From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cntb: 1.6 -> 1.7
Date: Thu, 16 Jul 2026 16:18:25 +0000
Message-ID: <542376.c4994151890@nixpkgs.nixlore.dev>
In-Reply-To: <542376@nixpkgs.nixlore.dev>
References: <542376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542376#issuecomment-4994151890
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`25f82fc`](https://github.com/Defelo/nixpkgs-review-gha/commit/25f82fc95ba922d5f59e31796567a510b87d7682))

Command: `nixpkgs-review pr 542376`
Commit: [`496f07e9d6e0f4ce8a57895a2928408d55e53fde`](https://github.com/NixOS/nixpkgs/commit/496f07e9d6e0f4ce8a57895a2928408d55e53fde) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/496f07e9d6e0f4ce8a57895a2928408d55e53fde..pull/542376/head))
Merge: [`732245f33fd43fc5c2f3d6702ed1e0f0f0f0c4cf`](https://github.com/NixOS/nixpkgs/commit/732245f33fd43fc5c2f3d6702ed1e0f0f0f0c4cf)

Logs: https://github.com/aciceri/nixpkgs-review-gha/actions/runs/29514722841/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/s25qp61sgpf6qi3f3z2zlmrbakyv8klc-cntb-1.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/92pksvpbr7q98b52czf2cvas272kmxyh-cntb-1.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/zjzbw7gcdpvgnig68bxnzb2ngbkxyswd-cntb-1.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cntb

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cntb

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- cntb

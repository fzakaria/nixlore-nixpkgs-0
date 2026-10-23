From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-policy-agent: 1.19.1 -> 1.21.2
Date: Fri, 23 Oct 2026 01:43:00 +0000
Message-ID: <560466.c6355359142@nixpkgs.nixlore.dev>
In-Reply-To: <560466@nixpkgs.nixlore.dev>
References: <560466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560466#issuecomment-6355359142
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 560466`
Commit: [`0e9df0bd866bcebc15525de1fa50fef9e4b5778d`](https://github.com/NixOS/nixpkgs/commit/0e9df0bd866bcebc15525de1fa50fef9e4b5778d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0e9df0bd866bcebc15525de1fa50fef9e4b5778d..pull/560466/head))
Merge: [`a956c789767fb877de0b031a4d5d7461e97ce0ba`](https://github.com/NixOS/nixpkgs/commit/a956c789767fb877de0b031a4d5d7461e97ce0ba)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39882420898/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7xzr4scscd9x2cs103v93mbgsg2dy453-matrix-authentication-service-1.27.0 \
  /nix/store/nqywmwvfp13fw68nmlaaf5scyvsf19aj-open-policy-agent-1.21.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3ayrazmvblrwd1xkdhnzyygd146pbhyf-matrix-authentication-service-1.27.0 \
  /nix/store/r8w075i53wcjqs6xj4qnp6yg4lj88lra-open-policy-agent-1.21.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dkrpw8ms1xgs8q0cpfcnc9nfakp0mgyn-open-policy-agent-1.21.2 \
  /nix/store/v3qgv3ynmqypj98cxb2y72jkymqxkmha-matrix-authentication-service-1.27.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- open-policy-agent
- matrix-authentication-service

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- open-policy-agent
- matrix-authentication-service

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- matrix-authentication-service
- open-policy-agent

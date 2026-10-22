From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apfel-llm: 1.10.0 -> 1.18.0
Date: Thu, 22 Oct 2026 11:30:33 +0000
Message-ID: <565008.c6339667180@nixpkgs.nixlore.dev>
In-Reply-To: <565008@nixpkgs.nixlore.dev>
References: <565008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565008#issuecomment-6339667180
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 565008`
Commit: [`10de004db58bf1aeb7bd7a6ec1ab3e6daa2f0220`](https://github.com/NixOS/nixpkgs/commit/10de004db58bf1aeb7bd7a6ec1ab3e6daa2f0220) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/10de004db58bf1aeb7bd7a6ec1ab3e6daa2f0220..pull/565008/head))
Merge: [`85e8f568bb0bac6e94124dde189e14f5c1ab7672`](https://github.com/NixOS/nixpkgs/commit/85e8f568bb0bac6e94124dde189e14f5c1ab7672)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39770145849/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f5kn75kf6wddkbwnwqx97fbpffn2lvsy-apfel-llm-1.16.0
```
---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- apfel-llm

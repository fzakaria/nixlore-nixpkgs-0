From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glang: init at 0.2.0
Date: Sat, 24 Oct 2026 04:05:27 +0000
Message-ID: <453737.c6379640748@nixpkgs.nixlore.dev>
In-Reply-To: <453737@nixpkgs.nixlore.dev>
References: <453737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453737#issuecomment-6379640748
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 453737`
Commit: [`90b82390d6bb13ca44d7ad34466d2da0ae8ebaeb`](https://github.com/NixOS/nixpkgs/commit/90b82390d6bb13ca44d7ad34466d2da0ae8ebaeb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/90b82390d6bb13ca44d7ad34466d2da0ae8ebaeb..pull/453737/head))
Merge: [`b655ca7de807f0554bf01af5071cb669c4950c6e`](https://github.com/NixOS/nixpkgs/commit/b655ca7de807f0554bf01af5071cb669c4950c6e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40060474971/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9mjhzndwj2mqd6kwqx1v33flnaq7b82x-glang-0.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/89wfll6rqmw4jvp4ap6lcbm49bhzjrhy-glang-0.2.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nwxc35833cwypq4hzfkkv52wgwarsqk6-glang-0.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- glang

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- glang

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- glang

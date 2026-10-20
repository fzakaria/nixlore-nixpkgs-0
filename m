From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sinkzone: init at 0.1.0
Date: Tue, 20 Oct 2026 03:09:38 +0000
Message-ID: <434155.c6282427379@nixpkgs.nixlore.dev>
In-Reply-To: <434155@nixpkgs.nixlore.dev>
References: <434155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434155#issuecomment-6282427379
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 434155`
Commit: [`5106c7a038f3615dbe1eae3df9bf24f300d51b66`](https://github.com/NixOS/nixpkgs/commit/5106c7a038f3615dbe1eae3df9bf24f300d51b66) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5106c7a038f3615dbe1eae3df9bf24f300d51b66..pull/434155/head))
Merge: [`cd456ce929430bde47d163b2406ad9f00417820d`](https://github.com/NixOS/nixpkgs/commit/cd456ce929430bde47d163b2406ad9f00417820d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39362438459/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q6b4a3vlkj2bh7b91hsan7n64l2x9i8h-sinkzone-0.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0n0qf25yix4fzxw4n892fkkmyqgpyqii-sinkzone-0.1.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xkky9yl88n4bw6x7rq6ayqad8f4rpiak-sinkzone-0.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sinkzone

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sinkzone

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- sinkzone

From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: 1.0.168 -> 1.0.171
Date: Thu, 19 Nov 2026 00:00:39 +0000
Message-ID: <589397.c6995285694@nixpkgs.nixlore.dev>
In-Reply-To: <589397@nixpkgs.nixlore.dev>
References: <589397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589397#issuecomment-6995285694
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589397`
Commit: [`0fde2cd50840c58e42e7182061b4c5751e48bd66`](https://github.com/NixOS/nixpkgs/commit/0fde2cd50840c58e42e7182061b4c5751e48bd66) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0fde2cd50840c58e42e7182061b4c5751e48bd66..pull/589397/head))
Merge: [`38f93115835a4c6c439a9ae0023972b071c6af0f`](https://github.com/NixOS/nixpkgs/commit/38f93115835a4c6c439a9ae0023972b071c6af0f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44417445369/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dpcz6aayg50c9imrdsip3jfah9pq37fp-discord-development-1.0.1026 \
  /nix/store/kzh4yiqq9f6byzzz4fzidy7y96cq92z4-discord-canary-1.0.2484 \
  /nix/store/5lqp8gf7bvkx799vnrr69dkcnsmxqa9k-discord-ptb-1.0.228 \
  /nix/store/a2215fq4cadwgqya8n5scy3nfflc89ms-discord-1.0.170
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/08q5dj9nsk2wf6c5c8j4q5y0dgk6ka8w-discord-0.0.423 \
  /nix/store/hxnd2h1l5px6bj0qpnjl1aav3gcgc39q-discord-canary-0.0.1567 \
  /nix/store/b8y4ypxxq8vkc2qqmg2r31db387c8dix-discord-ptb-0.0.272
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- discord-development
- discord-ptb
- discord-canary
- discord

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- discord
- discord-canary
- discord-ptb

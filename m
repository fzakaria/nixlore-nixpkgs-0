From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ziggity: 0.66.0 -> 0.70.0
Date: Mon, 30 Nov 2026 22:22:50 +0000
Message-ID: <595684.c7293767409@nixpkgs.nixlore.dev>
In-Reply-To: <595684@nixpkgs.nixlore.dev>
References: <595684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595684#issuecomment-7293767409
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595684`
Commit: [`c0b6092f4a1fa8c100dbbfb08bacb67f4405fdac`](https://github.com/NixOS/nixpkgs/commit/c0b6092f4a1fa8c100dbbfb08bacb67f4405fdac) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c0b6092f4a1fa8c100dbbfb08bacb67f4405fdac..pull/595684/head))
Merge: [`1f068268c4d4813984b4243f67c0474ad5d4e6ee`](https://github.com/NixOS/nixpkgs/commit/1f068268c4d4813984b4243f67c0474ad5d4e6ee)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46499671604/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0v6wpassww416mz6q6qv2mz6dh9sxbva-ziggity-0.70.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l0x2ijzkmdjcgj67ixdc789pl8n5q2ip-ziggity-0.70.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ziggity

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ziggity

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- ziggity

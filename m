From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crossmacro-daemon: 1.3.1 -> 1.5.1
Date: Wed, 21 Oct 2026 03:55:41 +0000
Message-ID: <570950.c6307645254@nixpkgs.nixlore.dev>
In-Reply-To: <570950@nixpkgs.nixlore.dev>
References: <570950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570950#issuecomment-6307645254
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 570950`
Commit: [`7e889278e41ffcbb1ae3990c156e44b38f932f7d`](https://github.com/NixOS/nixpkgs/commit/7e889278e41ffcbb1ae3990c156e44b38f932f7d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7e889278e41ffcbb1ae3990c156e44b38f932f7d..pull/570950/head))
Merge: [`0a4a02e5e693042906f145d0dc2a62758268b4ab`](https://github.com/NixOS/nixpkgs/commit/0a4a02e5e693042906f145d0dc2a62758268b4ab)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39540897857/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jl70fbg5a9ry7hbghic6y02qbi3914m0-crossmacro-daemon-1.5.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f8p3dy9mh1lffjzzsrr4i8mg5nq7c77m-crossmacro-daemon-1.5.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- crossmacro-daemon

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- crossmacro-daemon

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*

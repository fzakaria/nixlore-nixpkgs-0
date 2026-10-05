From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitify: 7.8.0 -> 7.9.0
Date: Mon, 05 Oct 2026 09:21:32 +0000
Message-ID: <570316.c5991643769@nixpkgs.nixlore.dev>
In-Reply-To: <570316@nixpkgs.nixlore.dev>
References: <570316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570316#issuecomment-5991643769
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0c5ee57`](https://github.com/Defelo/nixpkgs-review-gha/commit/0c5ee572d30921dedbc0da5f43b169ed24e4eb5b))

Command: `nixpkgs-review pr 570316`
Commit: [`cb01cb6ed2aeb71946e02c3c6db726b52a100609`](https://github.com/NixOS/nixpkgs/commit/cb01cb6ed2aeb71946e02c3c6db726b52a100609) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cb01cb6ed2aeb71946e02c3c6db726b52a100609..pull/570316/head))
Merge: [`582e22443107aad1a9da8d921e41dc2bfcfe1400`](https://github.com/NixOS/nixpkgs/commit/582e22443107aad1a9da8d921e41dc2bfcfe1400)

Triggered by @pineapplehunter (8869894)
Logs: https://github.com/pineapplehunter/nixpkgs-review-gha/actions/runs/37286989264/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://niks3.gweb.ihavenojob.work' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/plr3dv4wm6vljl39hc0jd81jsp65h3rn-gitify-7.9.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://niks3.gweb.ihavenojob.work' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/x1df34vr5y9n7cjn6wkm35cqbn13vq54-gitify-7.9.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://niks3.gweb.ihavenojob.work' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/g6k5c82ajkvw15k2f5arpqrlfc38592n-gitify-7.9.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- gitify

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- gitify

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- gitify

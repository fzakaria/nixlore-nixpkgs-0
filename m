From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dpp: 10.1.6 -> 10.1.7
Date: Tue, 24 Nov 2026 04:27:03 +0000
Message-ID: <592390.c7122030424@nixpkgs.nixlore.dev>
In-Reply-To: <592390@nixpkgs.nixlore.dev>
References: <592390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592390#issuecomment-7122030424
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592390`
Commit: [`63a03b0dc7ea449dbf0f6504a33512a65f221dba`](https://github.com/NixOS/nixpkgs/commit/63a03b0dc7ea449dbf0f6504a33512a65f221dba) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/63a03b0dc7ea449dbf0f6504a33512a65f221dba..pull/592390/head))
Merge: [`888c16f48f5825d645d72d125931dbbeda6faef0`](https://github.com/NixOS/nixpkgs/commit/888c16f48f5825d645d72d125931dbbeda6faef0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45325099683/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qlr764rp00jv5h559wfkvklq6qnfw5bd-dpp-10.1.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gja65a11rfdwk361rh4nv10bq0vnz3hf-dpp-10.1.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5vs8cmcwz3am7c83k42ya0cjwypybyix-dpp-10.1.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dpp

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dpp

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- dpp

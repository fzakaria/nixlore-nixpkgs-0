From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.posthog: 7.71.0 -> 7.81.1
Date: Mon, 02 Nov 2026 19:59:11 +0000
Message-ID: <581270.c6587084340@nixpkgs.nixlore.dev>
In-Reply-To: <581270@nixpkgs.nixlore.dev>
References: <581270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581270#issuecomment-6587084340
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b97195b`](https://github.com/Defelo/nixpkgs-review-gha/commit/b97195bc0662f940a3114d15a5f177bbe093cc0e))

Command: `nixpkgs-review pr 581270`
Commit: [`8684f1e808c469fb6545c7c308feeb4c8df80f9f`](https://github.com/NixOS/nixpkgs/commit/8684f1e808c469fb6545c7c308feeb4c8df80f9f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8684f1e808c469fb6545c7c308feeb4c8df80f9f..pull/581270/head))
Merge: [`8d62fdd1b8c3e7024af754eac8d4a0a58d4ff9a8`](https://github.com/NixOS/nixpkgs/commit/8d62fdd1b8c3e7024af754eac8d4a0a58d4ff9a8)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/41513154110/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/ilhdbk60hpgyshwm58n1mrri2krgmdnq-lasuite-meet-1.36.3-dist \
  /nix/store/fjcx2rz7j7lhpzq9az5rhsxi9isj9rcd-lasuite-docs-5.7.0 \
  /nix/store/hjs59q3as5bmij26srkmhirsr36w72r6-lasuite-meet-1.36.3 \
  /nix/store/1sj97lk0v0byd009ha3jh0qbzdfxrd1c-lasuite-drive-0.19.0-dist \
  /nix/store/ib7g8l4jps0jq358xpjph9y991wzzk2n-lasuite-docs-5.7.0-dist \
  /nix/store/kxkcdlf62fjqk1kizfhliaa6sw0grjdb-lasuite-drive-0.19.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/ngnyl31bq4lp5j9l1m7m1yidcnxg56xz-lasuite-meet-1.36.3-dist \
  /nix/store/ngn38g75majq6d74mx6dq5xq85ih213n-lasuite-docs-5.7.0 \
  /nix/store/pxz84vxprci5kk8109bkv9fzsg40s7dk-lasuite-docs-5.7.0-dist \
  /nix/store/3y9jl3bzbwpar1hm5vs8p1n6vjpabb2a-lasuite-meet-1.36.3 \
  /nix/store/p5pjd346bypfhsm3yfx7c22rqqdw7h2y-lasuite-drive-0.19.0-dist \
  /nix/store/zxhz5zizwx0arj0nafl9s8kd4b1hz43p-lasuite-drive-0.19.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- lasuite-meet
- lasuite-drive
- lasuite-docs

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- lasuite-meet
- lasuite-drive
- lasuite-docs

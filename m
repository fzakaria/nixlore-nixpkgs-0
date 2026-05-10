From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.symbolic: 12.18.3 -> 13.0.0
Date: Sun, 10 May 2026 19:38:30 +0000
Message-ID: <518809.c4416166126@nixpkgs.nixlore.dev>
In-Reply-To: <518809@nixpkgs.nixlore.dev>
References: <518809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518809#issuecomment-4416166126
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 518809 -a glitchtip.tests`
Commit: [`3cd8672d9c788eb2975fcb78f08f47278e82f1fe`](https://github.com/NixOS/nixpkgs/commit/3cd8672d9c788eb2975fcb78f08f47278e82f1fe) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3cd8672d9c788eb2975fcb78f08f47278e82f1fe..pull/518809/head))
Merge: [`9b90d3680429c6e4acbe6141fb65367867f47607`](https://github.com/NixOS/nixpkgs/commit/9b90d3680429c6e4acbe6141fb65367867f47607)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/25637612691

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518809-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/35cl1dmwb19b8b99ibpmw2q8gmikbynd-blint-3.0.5 \
  /nix/store/fwr8wlr6anlg6cwwmchkrwnvzbxfx2ib-blint-3.0.5-dist \
  /nix/store/akd7l1m9lvnp49b639qdvffdv1a6i47i-glitchtip-6.1.6 \
  /nix/store/68rg5dmsh3f6fijpv8q8c2da9f42nrh0-vm-test-run-glitchtip \
  /nix/store/yxxfvi2knfx3ynm4klvrsszf0ngany16-python3.13-symbolic-13.0.0 \
  /nix/store/wzzg0qq3mqhivcgmv1wksdlb0lygbpfi-python3.13-symbolic-13.0.0-dist \
  /nix/store/zyvpwnxkghbrc828j4i2in5x9bgl7cca-python3.14-symbolic-13.0.0 \
  /nix/store/kzpb2fc5vc1438nr3azknffmp0wi0bvh-python3.14-symbolic-13.0.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518809-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/yydzf7v8ckc0si5s3p8akm295ya44dgz-blint-3.0.5 \
  /nix/store/whbyay9wmia0blhxwc7fbh2sqqjiq7xc-blint-3.0.5-dist \
  /nix/store/v46mhk7nw4chi4jmmyi9yzfs1ghyzrgp-glitchtip-6.1.6 \
  /nix/store/372qzvd2jc7vqval0g12srkh7ddv9702-python3.13-symbolic-13.0.0 \
  /nix/store/y8kc4l53wsmna6gbwji05m8yyhb1j863-python3.13-symbolic-13.0.0-dist \
  /nix/store/076qc8clwk059azjlm2nrhddmvhwf3k2-python3.14-symbolic-13.0.0 \
  /nix/store/fjbvwwl74ldiw3jpd6k3knd59cn5hyf1-python3.14-symbolic-13.0.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-518809-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rq9mh4dfp1c8vfzyqcyg5v3a936mhb4n-blint-3.0.5 \
  /nix/store/baa0mlfpv8arscrvyyd4p4vyzi5jxrn6-blint-3.0.5-dist \
  /nix/store/g64cgpc8wlav200m8p1gz0zbck7wjr75-python3.13-symbolic-13.0.0 \
  /nix/store/b53m42kfv6m0kiq3ckvnpdg1yh30nnji-python3.13-symbolic-13.0.0-dist \
  /nix/store/paxsqlcw5afgbpqwpvg3jqprvjqbyi6w-python3.14-symbolic-13.0.0 \
  /nix/store/il0dxqiq256j03n596kxh15di812ncb4-python3.14-symbolic-13.0.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- blint
- blint.dist
- glitchtip
- glitchtip.tests.glitchtip
- python313Packages.symbolic
- python313Packages.symbolic.dist
- python314Packages.symbolic
- python314Packages.symbolic.dist

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- blint
- blint.dist
- glitchtip
- python313Packages.symbolic
- python313Packages.symbolic.dist
- python314Packages.symbolic
- python314Packages.symbolic.dist

  :grey_question: 1 package not supported by the current system:

- glitchtip.tests.glitchtip

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 6 packages built:

- blint
- blint.dist
- python313Packages.symbolic
- python313Packages.symbolic.dist
- python314Packages.symbolic
- python314Packages.symbolic.dist

  :grey_question: 1 package not supported by the current system:

- glitchtip.tests.glitchtip

From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zipline: 4.4.2 -> 4.5.2
Date: Tue, 07 Apr 2026 09:29:57 +0000
Message-ID: <507118.c4197952933@nixpkgs.nixlore.dev>
In-Reply-To: <507118@nixpkgs.nixlore.dev>
References: <507118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507118#issuecomment-4197952933
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 507118 -a zipline.tests`
Commit: [`f16ece0769d4c40910d6dd86285b2c47ed868b35`](https://github.com/NixOS/nixpkgs/commit/f16ece0769d4c40910d6dd86285b2c47ed868b35) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f16ece0769d4c40910d6dd86285b2c47ed868b35..pull/507118/head))
Merge: [`9a81a9565fbab83bc2367d8f72163f67140c1dbe`](https://github.com/NixOS/nixpkgs/commit/9a81a9565fbab83bc2367d8f72163f67140c1dbe)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/24074121898

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-507118-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/n09pm0xiykq6if75gdfpf979pm9dcdzg-zipline-4.5.2 \
  /nix/store/w37d0bgnb5jkgkqz76gxxpxk4zmlm0z8-vm-test-run-zipline
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-507118-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/hvx3vdl6qan2v2f57c84dlaxc0gkb3w2-zipline-4.5.2
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- zipline
- zipline.tests.zipline

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zipline

  :grey_question: 1 package not supported by the current system:

- zipline.tests.zipline

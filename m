From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] chhoto-url: 6.5.3 -> 6.5.4
Date: Tue, 06 Jan 2026 15:34:00 +0000
Message-ID: <477466.c3715154633@nixpkgs.nixlore.dev>
In-Reply-To: <477466@nixpkgs.nixlore.dev>
References: <477466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477466#issuecomment-3715154633
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 477466 -a chhoto-url.tests`
Commit: [`2eb9c9e3ca089a7fd76fa389848c29926862bb03`](https://github.com/NixOS/nixpkgs/commit/2eb9c9e3ca089a7fd76fa389848c29926862bb03) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2eb9c9e3ca089a7fd76fa389848c29926862bb03..pull/477466/head))
Merge: [`7520c31211ff7a9c050accf580fd7964c2e09a2e`](https://github.com/NixOS/nixpkgs/commit/7520c31211ff7a9c050accf580fd7964c2e09a2e)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/20752986552

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-477466-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/q8lby62gw5xbn740a6cf95wflkw2kqq2-chhoto-url-6.5.4 \
  /nix/store/g4krxj0cvy5kdpvvhj5inapk8vd6kvpf-vm-test-run-chhoto-url
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-477466-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/n5y6jz701sg1z6x62mp6hivd594j6wnr-chhoto-url-6.5.4
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- chhoto-url
- chhoto-url.tests.chhoto-url

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- chhoto-url

  :grey_question: 1 package not supported by the current system:

- chhoto-url.tests.chhoto-url

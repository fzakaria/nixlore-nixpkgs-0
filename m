From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cntb: 1.5.5 -> 1.6
Date: Sat, 28 Mar 2026 08:23:35 +0000
Message-ID: <503353.c4147603760@nixpkgs.nixlore.dev>
In-Reply-To: <503353@nixpkgs.nixlore.dev>
References: <503353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503353#issuecomment-4147603760
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 503353`
Commit: [`e70a4ec0503256d770be83525cdc3dd229364db4`](https://github.com/NixOS/nixpkgs/commit/e70a4ec0503256d770be83525cdc3dd229364db4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e70a4ec0503256d770be83525cdc3dd229364db4..pull/503353/head))
Merge: [`58a961b29364106d017faed3cd0f18b657816fc6`](https://github.com/NixOS/nixpkgs/commit/58a961b29364106d017faed3cd0f18b657816fc6)

Logs: https://github.com/aciceri/nixpkgs-review-gha/actions/runs/23681133886

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-503353-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/k5p6pnkkhdnlynn5x3gyvwqslfriw4y7-cntb-1.6
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-503353-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/hfpi0acfrkaxkwzvsklh8qdxm72xwym5-cntb-1.6
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-503353-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/rha5nl3k9h46azhack86pvanh6zbf7k1-cntb-1.6
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-503353-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/lj9zvyip75kvbvy5znrp8a8rfr3sjsq1-cntb-1.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cntb

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cntb

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- cntb

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- cntb

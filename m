From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] golangci-lint: 2.14.0 -> 2.15.0
Date: Mon, 23 Nov 2026 18:42:22 +0000
Message-ID: <592094.c7110538478@nixpkgs.nixlore.dev>
In-Reply-To: <592094@nixpkgs.nixlore.dev>
References: <592094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592094#issuecomment-7110538478
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`624a2c3`](https://github.com/Defelo/nixpkgs-review-gha/commit/624a2c3d2cfeaf2d4263ff894a3558f5bab91778))

Command: `nixpkgs-review pr 592094`
Commit: [`99de8464a79b723e7c207f8a09ee44cf961f6b45`](https://github.com/NixOS/nixpkgs/commit/99de8464a79b723e7c207f8a09ee44cf961f6b45) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/99de8464a79b723e7c207f8a09ee44cf961f6b45..pull/592094/head))
Merge: [`0290dab61568d6768c635a3f34d663061a333194`](https://github.com/NixOS/nixpkgs/commit/0290dab61568d6768c635a3f34d663061a333194)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/45240400999/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/rzz78acxj18kh66ljy5y2mdijainggm5-golangci-lint-2.15.0 \
  /nix/store/bk242400mvnf88vrhbvydfn4zwbw66yj-golangci-lint-langserver-0.0.12
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/zq1fwcjarc12ymagrl0gmdnhgdkda8wn-golangci-lint-2.15.0 \
  /nix/store/igxprvgiyqlxwy4xnlnlkkasnh153xcd-golangci-lint-langserver-0.0.12
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- golangci-lint
- golangci-lint-langserver

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- golangci-lint
- golangci-lint-langserver

From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libetpan: 1.10.1 -> 2.0.1
Date: Tue, 24 Nov 2026 22:18:57 +0000
Message-ID: <592414.c7146078143@nixpkgs.nixlore.dev>
In-Reply-To: <592414@nixpkgs.nixlore.dev>
References: <592414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592414#issuecomment-7146078143
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592414`
Commit: [`e5ffa831ad9e8f2ebdbf95e62388b829eaf3a433`](https://github.com/NixOS/nixpkgs/commit/e5ffa831ad9e8f2ebdbf95e62388b829eaf3a433) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e5ffa831ad9e8f2ebdbf95e62388b829eaf3a433..pull/592414/head))
Merge: [`28cb09266477e158aca79257d1b954d2aad5107c`](https://github.com/NixOS/nixpkgs/commit/28cb09266477e158aca79257d1b954d2aad5107c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45497835169/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q72a65q8z5flsix0slj284dbvx4zfwvb-claws-mail-4.4.0 \
  /nix/store/w8jwy5lr8yfhfys0labg0b9f3qlnrb9p-libetpan-2.0.1 \
  /nix/store/9by13y1a4as0ddhb97mhmhn355ifvys8-libetpan-2.0.1-dev \
  /nix/store/m7qlmvqai07hf9abrr3hqswcnqacxvpb-claws-mail-4.4.0-dev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kqpn6kx0gw0vrdv0gv806xkjr06vi93d-libetpan-2.0.1 \
  /nix/store/whg60n54whc0y096l405nd2n6wixy5k1-claws-mail-4.4.0-dev \
  /nix/store/g2ziwr2la9231cd8bbymh84rj9229idx-claws-mail-4.4.0 \
  /nix/store/d3fzak3a7f16jkp60a99i7vqchnr7h0w-libetpan-2.0.1-dev
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b8036wh5xdh8xydw4044fpmav57q587k-libetpan-2.0.1 \
  /nix/store/fd97g6zwzwhjpi9ai5gbzwx1a3z6j8f5-libetpan-2.0.1-dev
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- libetpan
- claws-mail

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- libetpan
- claws-mail

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- libetpan

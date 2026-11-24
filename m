From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goose: 3.30.0 -> 3.30.1
Date: Tue, 24 Nov 2026 07:19:07 +0000
Message-ID: <591987.c7124857332@nixpkgs.nixlore.dev>
In-Reply-To: <591987@nixpkgs.nixlore.dev>
References: <591987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591987#issuecomment-7124857332
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591987`
Commit: [`9e89d7c7b73be44a4fb7f2e9f187b29d26fd2026`](https://github.com/NixOS/nixpkgs/commit/9e89d7c7b73be44a4fb7f2e9f187b29d26fd2026) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9e89d7c7b73be44a4fb7f2e9f187b29d26fd2026..pull/591987/head))
Merge: [`70afbfa2190e1d83d124438952bb805c34a1d0df`](https://github.com/NixOS/nixpkgs/commit/70afbfa2190e1d83d124438952bb805c34a1d0df)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45345988881/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wyb6ldysikc3z8bccsh8724cc0962ksk-goose-3.30.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/05wpzb3yxlkdyldsy12xzf30hrzd6ynd-goose-3.30.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n85bp5888jcv12c146aadfly6d9zqmzs-goose-3.30.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- goose

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- goose

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- goose

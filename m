From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ani-cli: 5.1 -> 5.2
Date: Fri, 27 Nov 2026 06:01:02 +0000
Message-ID: <593373.c7211141588@nixpkgs.nixlore.dev>
In-Reply-To: <593373@nixpkgs.nixlore.dev>
References: <593373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593373#issuecomment-7211141588
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593373`
Commit: [`cffc89f3af6a880d08852e0271143c3899a49c74`](https://github.com/NixOS/nixpkgs/commit/cffc89f3af6a880d08852e0271143c3899a49c74) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cffc89f3af6a880d08852e0271143c3899a49c74..pull/593373/head))
Merge: [`f931189f26042fca268efe2860c16e8854031e21`](https://github.com/NixOS/nixpkgs/commit/f931189f26042fca268efe2860c16e8854031e21)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45948797266/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pqsp0bni7fffy3nrn1kdpha46fhyqjsk-ani-cli-5.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zfhf2z7s4wgysvj9d7yib86hbqirjg14-ani-cli-5.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zw3rsvaizxi3jccpzjprfymh5p5w0n4p-ani-cli-5.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ani-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ani-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ani-cli

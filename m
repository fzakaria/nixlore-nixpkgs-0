From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] otpclient: 5.1.8 -> 5.3.3
Date: Thu, 22 Oct 2026 15:58:44 +0000
Message-ID: <564081.c6345204859@nixpkgs.nixlore.dev>
In-Reply-To: <564081@nixpkgs.nixlore.dev>
References: <564081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564081#issuecomment-6345204859
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 564081`
Commit: [`a7d061bbd9ce61e71a3da87c03ab9969d52ecbb6`](https://github.com/NixOS/nixpkgs/commit/a7d061bbd9ce61e71a3da87c03ab9969d52ecbb6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a7d061bbd9ce61e71a3da87c03ab9969d52ecbb6..pull/564081/head))
Merge: [`13bfc3124bc9f469ce1317122b5abb66623fdc82`](https://github.com/NixOS/nixpkgs/commit/13bfc3124bc9f469ce1317122b5abb66623fdc82)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39806956000/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bikfn6lapxmdrdhpx1s6251hdgdwdjf5-otpclient-5.2.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9a4c9ywiq2yyszj7ghq0ygwhnnrr458l-otpclient-5.2.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- otpclient

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- otpclient

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*

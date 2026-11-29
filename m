From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.pktgen: 26.03.0 -> 26.11.0
Date: Sun, 29 Nov 2026 23:41:44 +0000
Message-ID: <595255.c7264654907@nixpkgs.nixlore.dev>
In-Reply-To: <595255@nixpkgs.nixlore.dev>
References: <595255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595255#issuecomment-7264654907
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595255`
Commit: [`03894f4db6738fa18a88249a0d0ad0d7344b7742`](https://github.com/NixOS/nixpkgs/commit/03894f4db6738fa18a88249a0d0ad0d7344b7742) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/03894f4db6738fa18a88249a0d0ad0d7344b7742..pull/595255/head))
Merge: [`5e2073e065fd91fe464d46ceba50b8561b733388`](https://github.com/NixOS/nixpkgs/commit/5e2073e065fd91fe464d46ceba50b8561b733388)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46324487180/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/78mynnv1wqxsxvi082g5wpsrcbkafr6b-pktgen-26.11.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/68rmr5gfyf0kmmcr7h2w75jjqnszsyv5-pktgen-26.11.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pktgen (linuxPackages.pktgen)

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pktgen (linuxPackages.pktgen)

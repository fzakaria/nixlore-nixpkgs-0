From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] novelwriter: 26.2.2 -> 26.2.3
Date: Thu, 26 Nov 2026 01:43:10 +0000
Message-ID: <592858.c7180055458@nixpkgs.nixlore.dev>
In-Reply-To: <592858@nixpkgs.nixlore.dev>
References: <592858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592858#issuecomment-7180055458
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592858`
Commit: [`6ec8df99b0ee643b0d66542e8eceadc2226e0044`](https://github.com/NixOS/nixpkgs/commit/6ec8df99b0ee643b0d66542e8eceadc2226e0044) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6ec8df99b0ee643b0d66542e8eceadc2226e0044..pull/592858/head))
Merge: [`f6884a21a7ed198adf3fdf0014ed88785ca28548`](https://github.com/NixOS/nixpkgs/commit/f6884a21a7ed198adf3fdf0014ed88785ca28548)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45737364774/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ii1vyvxmz0abqzwc91qga59cz0adj0im-novelwriter-26.2.3-dist \
  /nix/store/ypij4mfgp92dk56msgbqlji6sj2q9n47-novelwriter-26.2.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nc3yc2dxan2hp1vrcfw5kajwzism3v4l-novelwriter-26.2.3 \
  /nix/store/ac0lfscp8bfv6zfsiay33wc438kv6j4p-novelwriter-26.2.3-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- novelwriter

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- novelwriter

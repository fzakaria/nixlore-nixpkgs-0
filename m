From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rusty-psn: 0.6.0 -> 0.7.1
Date: Sun, 25 Oct 2026 02:11:55 +0000
Message-ID: <576076.c6392318514@nixpkgs.nixlore.dev>
In-Reply-To: <576076@nixpkgs.nixlore.dev>
References: <576076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576076#issuecomment-6392318514
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576076`
Commit: [`9ba1d0ceec77b9859f5cdfd862b582fa1e6dda8a`](https://github.com/NixOS/nixpkgs/commit/9ba1d0ceec77b9859f5cdfd862b582fa1e6dda8a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9ba1d0ceec77b9859f5cdfd862b582fa1e6dda8a..pull/576076/head))
Merge: [`d1cd959b9ab1added9e787851e0850e36ab94477`](https://github.com/NixOS/nixpkgs/commit/d1cd959b9ab1added9e787851e0850e36ab94477)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40152824804/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ahv4b53dglx08n2d8crvjfb525xmad05-rusty-psn-0.7.0 \
  /nix/store/hyrd7f13ir1nyffpcxa5i9yjbr76vnir-rusty-psn-0.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- rusty-psn
- rusty-psn-gui

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

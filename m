From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-postfix-exporter: 0.20.4 -> 0.21.3
Date: Wed, 21 Oct 2026 08:25:44 +0000
Message-ID: <570429.c6311517787@nixpkgs.nixlore.dev>
In-Reply-To: <570429@nixpkgs.nixlore.dev>
References: <570429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570429#issuecomment-6311517787
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 570429`
Commit: [`1eb594010026b6c241cf16caa21d22f88e0ba8c5`](https://github.com/NixOS/nixpkgs/commit/1eb594010026b6c241cf16caa21d22f88e0ba8c5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1eb594010026b6c241cf16caa21d22f88e0ba8c5..pull/570429/head))
Merge: [`7e16e217702a1932eadbaab7b0ce3d1fb1719954`](https://github.com/NixOS/nixpkgs/commit/7e16e217702a1932eadbaab7b0ce3d1fb1719954)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39565715162/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qnpyq8vq6gakjrk8kqmqh9cagfs9jdhm-postfix_exporter-0.21.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xbhaj6rlk3n15d9wrs58v8hydqfphikb-postfix_exporter-0.21.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- prometheus-postfix-exporter

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- prometheus-postfix-exporter

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*

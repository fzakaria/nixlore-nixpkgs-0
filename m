From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gaugePlugins.go: 0.4.0 -> 0.5.2
Date: Sun, 22 Nov 2026 08:57:28 +0000
Message-ID: <591579.c7076840327@nixpkgs.nixlore.dev>
In-Reply-To: <591579@nixpkgs.nixlore.dev>
References: <591579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591579#issuecomment-7076840327
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591579`
Commit: [`f21011e499eaba3b373bcef782f6d83af025ce5a`](https://github.com/NixOS/nixpkgs/commit/f21011e499eaba3b373bcef782f6d83af025ce5a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f21011e499eaba3b373bcef782f6d83af025ce5a..pull/591579/head))
Merge: [`c21c83d77b6f4cf66674a7fab6b6b9e2af56d300`](https://github.com/NixOS/nixpkgs/commit/c21c83d77b6f4cf66674a7fab6b6b9e2af56d300)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45004540666/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/klszglvfhz33klw3xhqnqpmlmnar9h0q-gauge-plugin-go-0.5.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p44wibpc2fh8hc5b24m7cp2i685x1c42-gauge-plugin-go-0.5.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gaugePlugins.go

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gaugePlugins.go

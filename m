From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.asyncsleepiq: 1.9.0 -> 1.9.1
Date: Sun, 22 Nov 2026 08:46:50 +0000
Message-ID: <591594.c7076731485@nixpkgs.nixlore.dev>
In-Reply-To: <591594@nixpkgs.nixlore.dev>
References: <591594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591594#issuecomment-7076731485
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591594`
Commit: [`3b8c2c3a9fd749cfda352cdfbf11362e468d5b3a`](https://github.com/NixOS/nixpkgs/commit/3b8c2c3a9fd749cfda352cdfbf11362e468d5b3a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3b8c2c3a9fd749cfda352cdfbf11362e468d5b3a..pull/591594/head))
Merge: [`1d0c4f8dfc57d6ba3697d02ae6f2b81cab6469d4`](https://github.com/NixOS/nixpkgs/commit/1d0c4f8dfc57d6ba3697d02ae6f2b81cab6469d4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45002940592/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a7yv9hz5r3hk47g8jm3n8sa3csqg00y0-python3.14-asyncsleepiq-1.9.1 \
  /nix/store/098q30w7ymavl6pfhcjij18bciadg3aq-python3.13-asyncsleepiq-1.9.1 \
  /nix/store/1kv97w4vz9kbw8srmycmq1d3pypa4a9i-python3.14-asyncsleepiq-1.9.1-dist \
  /nix/store/iawwmysr2vqxjpyy6x7sbnvjf1mnwx1j-python3.13-asyncsleepiq-1.9.1-dist \
  /nix/store/9vkmjv4p2b2ga673fbffgi5g1i8cgy1k-homeassistant-test-sleepiq-2026.11.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8r0rhbrdvvl2m53ndm9v32fr9395p3dy-python3.13-asyncsleepiq-1.9.1 \
  /nix/store/p3lpz6aasgysqr8ldr8dggbxsx04rdvb-python3.13-asyncsleepiq-1.9.1-dist \
  /nix/store/7h8dwjg538vpzkfhlkpk42jw6n8nkgrw-python3.14-asyncsleepiq-1.9.1-dist \
  /nix/store/77c33j951l492a4n5wrfzcajprpq5012-python3.14-asyncsleepiq-1.9.1 \
  /nix/store/a1adja87kg89iinlg2jil10v6f6ay9wy-homeassistant-test-sleepiq-2026.11.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/488x608c47jr0ri9l4qsa1bm4715az4z-python3.13-asyncsleepiq-1.9.1 \
  /nix/store/82vlhrw204iv234ah99vhdln6qwj6rv2-python3.14-asyncsleepiq-1.9.1-dist \
  /nix/store/2npwqh2s0yd13sjvricxqy6rqp50v3iw-python3.13-asyncsleepiq-1.9.1-dist \
  /nix/store/7ygydcw91ll5lb2msi3h8sxls1fh718i-python3.14-asyncsleepiq-1.9.1
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.asyncsleepiq
- python313Packages.asyncsleepiq
- tests.home-assistant-components.sleepiq

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.asyncsleepiq
- python314Packages.asyncsleepiq
- tests.home-assistant-components.sleepiq

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.asyncsleepiq
- python314Packages.asyncsleepiq

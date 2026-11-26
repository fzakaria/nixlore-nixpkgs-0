From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.svgdigitizer: 0.14.5 -> 0.16.0
Date: Thu, 26 Nov 2026 04:27:08 +0000
Message-ID: <592771.c7182607129@nixpkgs.nixlore.dev>
In-Reply-To: <592771@nixpkgs.nixlore.dev>
References: <592771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592771#issuecomment-7182607129
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592771`
Commit: [`3a58ed226aded17d815cb61ad997c17d51f93e4e`](https://github.com/NixOS/nixpkgs/commit/3a58ed226aded17d815cb61ad997c17d51f93e4e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3a58ed226aded17d815cb61ad997c17d51f93e4e..pull/592771/head))
Merge: [`f2ae54e94a1571b157e171b8afe6f75720083708`](https://github.com/NixOS/nixpkgs/commit/f2ae54e94a1571b157e171b8afe6f75720083708)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45753658453/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/448hlzwhf236hq0b3438nyrmkrjjjlmm-python3.14-svgdigitizer-0.16.0 \
  /nix/store/dja6mys5x3rpiqpfnri59i0b35cl2725-python3.13-svgdigitizer-0.16.0 \
  /nix/store/ddsfgqxbv0znqwx72pj54kzzmbb7dx8c-python3.14-svgdigitizer-0.16.0-dist \
  /nix/store/l505i6v3djk2rlyaqm1afmc5bxmy9ml7-python3.13-svgdigitizer-0.16.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n1z8psmsra0qz0y6lr0l0k5krc36897s-python3.13-svgdigitizer-0.16.0 \
  /nix/store/80bi916kdfdbdnramfwhdkly21cc4wh2-python3.14-svgdigitizer-0.16.0-dist \
  /nix/store/nh5sxda3jizxmqv9py4nawr3pna1lpbn-python3.13-svgdigitizer-0.16.0-dist \
  /nix/store/nl6b3d7dwya0lq9z82wfga3rvpck6q28-python3.14-svgdigitizer-0.16.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kj3kcwg209yjlc9qmg17hsd9as0a490p-python3.14-svgdigitizer-0.16.0 \
  /nix/store/dqfw3517d0mzdbz7l701w50ajiss0rjs-python3.13-svgdigitizer-0.16.0 \
  /nix/store/v9y3s4gn1ppn5xyxq9ngc29znqapk4zh-python3.13-svgdigitizer-0.16.0-dist \
  /nix/store/sl46198kp3jr8g567wljn8vrivbgvhxh-python3.14-svgdigitizer-0.16.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.svgdigitizer
- python313Packages.svgdigitizer

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.svgdigitizer
- python313Packages.svgdigitizer

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.svgdigitizer
- python314Packages.svgdigitizer

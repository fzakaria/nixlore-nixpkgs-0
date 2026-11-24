From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llm-gemini: 0.36 -> 0.38.1
Date: Tue, 24 Nov 2026 07:38:52 +0000
Message-ID: <591886.c7125217126@nixpkgs.nixlore.dev>
In-Reply-To: <591886@nixpkgs.nixlore.dev>
References: <591886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591886#issuecomment-7125217126
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591886`
Commit: [`42ce2c3445e71459edc525be71c8e73e74002c8c`](https://github.com/NixOS/nixpkgs/commit/42ce2c3445e71459edc525be71c8e73e74002c8c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/42ce2c3445e71459edc525be71c8e73e74002c8c..pull/591886/head))
Merge: [`b1a2d8321f121d19fc6683b29213a76add6f6273`](https://github.com/NixOS/nixpkgs/commit/b1a2d8321f121d19fc6683b29213a76add6f6273)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45348156020/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q41x7i7rw5jvk0cx79qrvs40d29d5l2z-python3.13-llm-gemini-0.38.1 \
  /nix/store/kakc7whc1nlc6zy9r9pc4v97p14mkzzi-python3.13-llm-gemini-0.38.1-dist \
  /nix/store/8mam5b5sl4izjicc2irdws5d8m5isvwm-python3.14-llm-gemini-0.38.1-dist \
  /nix/store/5ng5n66p8infmnwv6p05nyq48dl3k81v-python3.14-llm-gemini-0.38.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jv5a6apyvlnj59yafda1j1qvf8zr5j52-python3.14-llm-gemini-0.38.1-dist \
  /nix/store/x953mh8faigcfgx8j7igna6w0pczbzc0-python3.13-llm-gemini-0.38.1-dist \
  /nix/store/2cs1dl6gnkwcah6a5pwf6qr4vz1166s2-python3.14-llm-gemini-0.38.1 \
  /nix/store/p4f5n2dzjha1a2h1f4gy9bbgv4s9g726-python3.13-llm-gemini-0.38.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wihb4mbc25l7l07x52n93lhcjiww0xiw-python3.14-llm-gemini-0.38.1-dist \
  /nix/store/myi7ac2dqxdqkgbwf4hhm26bp9ggmc5l-python3.13-llm-gemini-0.38.1 \
  /nix/store/6vbf0cz0z2vbg3q2mbcqsjadyaxfsvf7-python3.13-llm-gemini-0.38.1-dist \
  /nix/store/817nj9lpqayqqm3465qwjr7mx2qhyyp2-python3.14-llm-gemini-0.38.1
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.llm-gemini
- python313Packages.llm-gemini

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.llm-gemini
- python313Packages.llm-gemini

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.llm-gemini
- python314Packages.llm-gemini

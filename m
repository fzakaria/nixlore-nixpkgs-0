From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langchain-huggingface: 1.2.3 -> 1.3.0
Date: Fri, 27 Nov 2026 12:00:00 +0000
Message-ID: <594044.c7217718189@nixpkgs.nixlore.dev>
In-Reply-To: <594044@nixpkgs.nixlore.dev>
References: <594044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594044#issuecomment-7217718189
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594044`
Commit: [`2dcab2b24032c763d08687542556ef54f2e6bca7`](https://github.com/NixOS/nixpkgs/commit/2dcab2b24032c763d08687542556ef54f2e6bca7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2dcab2b24032c763d08687542556ef54f2e6bca7..pull/594044/head))
Merge: [`19b94b34e597a7e3abd09e78460a1acc54e938c9`](https://github.com/NixOS/nixpkgs/commit/19b94b34e597a7e3abd09e78460a1acc54e938c9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45994178144/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6hlcilhpgqb89xq5vljakk1mxcz4xq8b-python3.14-langchain-huggingface-1.3.0 \
  /nix/store/25s8najqxjwdhy2h191w8isv77wmcghp-python3.14-langchain-huggingface-1.3.0-dist \
  /nix/store/lg1w60wjqf0q6111zl09czv7r4phbjhm-python3.13-langchain-huggingface-1.3.0-dist \
  /nix/store/0bk6hzki01v2ppjc53mqrgq0313vssdi-python3.13-langchain-huggingface-1.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vmcbc6v0msz24qdnn3lqms09cr1qq0b4-python3.13-langchain-huggingface-1.3.0 \
  /nix/store/ckgz6b8za9vxc5p0jxq6394l6mzr7c34-python3.13-langchain-huggingface-1.3.0-dist \
  /nix/store/6mdbzkv1ms2dj8p2f1ij7nh7wllbf01r-python3.14-langchain-huggingface-1.3.0 \
  /nix/store/khwqg6np66yxlscqghz0j3ppml8w2gmw-python3.14-langchain-huggingface-1.3.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nycdac2zxasamq27yk8ckzks8yklrk1g-python3.14-langchain-huggingface-1.3.0-dist \
  /nix/store/f998r1100d5x5wicqy0ld4sslqrwj073-python3.13-langchain-huggingface-1.3.0-dist \
  /nix/store/y1lkrw79sikkic3b5byifyzf0mzpvb56-python3.13-langchain-huggingface-1.3.0 \
  /nix/store/kr62jn04mn7jxswng83f8c5351p48k4s-python3.14-langchain-huggingface-1.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.langchain-huggingface
- python314Packages.langchain-huggingface

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.langchain-huggingface
- python313Packages.langchain-huggingface

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.langchain-huggingface
- python314Packages.langchain-huggingface

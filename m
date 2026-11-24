From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llama-index-embeddings-ollama: 0.10.0 -> 0.11.0
Date: Tue, 24 Nov 2026 21:35:23 +0000
Message-ID: <592536.c7145129286@nixpkgs.nixlore.dev>
In-Reply-To: <592536@nixpkgs.nixlore.dev>
References: <592536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592536#issuecomment-7145129286
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592536`
Commit: [`b6f765974d9d275649e5e4972c422ad0d7b5fc7c`](https://github.com/NixOS/nixpkgs/commit/b6f765974d9d275649e5e4972c422ad0d7b5fc7c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b6f765974d9d275649e5e4972c422ad0d7b5fc7c..pull/592536/head))
Merge: [`ecb14a6dca85fd6f28c3cabd518483ef1eb0ef70`](https://github.com/NixOS/nixpkgs/commit/ecb14a6dca85fd6f28c3cabd518483ef1eb0ef70)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45486523318/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/aac14w5hx2jxshh0qjp88ijpqw8gqr1w-python3.14-llama-index-embeddings-ollama-0.11.0 \
  /nix/store/jic735xhld68mynwl07wdbpkb353qzrr-python3.14-llama-index-embeddings-ollama-0.11.0-dist \
  /nix/store/02mbg6mx4hzq4rzklj3ab44p3y3lj6g3-paperless-ngx-3.5.1 \
  /nix/store/8c7n3g06fia359ibm0k9z0nz0fkzb58v-paperless-ngx-3.5.1-dist \
  /nix/store/8mjjxkvsyjay11qidn5wv0v1id9kj5gp-python3.13-llama-index-embeddings-ollama-0.11.0-dist \
  /nix/store/r397nljyrwyy0r4by83mncykzzsvhnzb-python3.13-llama-index-embeddings-ollama-0.11.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4r260sw22y183wkjfw4vhgm44p3nx6ys-python3.13-llama-index-embeddings-ollama-0.11.0 \
  /nix/store/q1gfkg71zzsih6dxz1jss7n9iis5cf7d-python3.14-llama-index-embeddings-ollama-0.11.0 \
  /nix/store/n9d2kx45kn2bliwm08i9z8s050aya0vf-python3.13-llama-index-embeddings-ollama-0.11.0-dist \
  /nix/store/d75i2736snrnf5gyjhci5jfqvbqyji96-python3.14-llama-index-embeddings-ollama-0.11.0-dist \
  /nix/store/l9igjsbizg456yh0dgk4p1396wj00vdk-paperless-ngx-3.5.1-dist \
  /nix/store/vdh29zldz5xrap66gxskllkh4a6b5h9g-paperless-ngx-3.5.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0ksn9i4a5j975mgvh8rzz08apzwi1fwn-python3.13-llama-index-embeddings-ollama-0.11.0-dist \
  /nix/store/qj3nzcxpzr5lj1z9w2ji24wzcvb5xlw6-paperless-ngx-3.5.1 \
  /nix/store/sq04s7l6n0sqwfis90qzp4yrgqxiv1kq-python3.14-llama-index-embeddings-ollama-0.11.0 \
  /nix/store/qmpcyykc03v9pazcpmqrjklbv44kqas9-python3.14-llama-index-embeddings-ollama-0.11.0-dist \
  /nix/store/94sa8plr80gx1byzx4wdz349qz5x3g2l-paperless-ngx-3.5.1-dist \
  /nix/store/nf1m0wbbcyxh9hxygi6ggmsqyj76x6k3-python3.13-llama-index-embeddings-ollama-0.11.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-embeddings-ollama
- paperless-ngx

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.llama-index-embeddings-ollama
- python314Packages.llama-index-embeddings-ollama
- paperless-ngx

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- paperless-ngx
- python313Packages.llama-index-embeddings-ollama
- python314Packages.llama-index-embeddings-ollama

From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pinecone: 9.1.0 -> 10.0.0
Date: Fri, 23 Oct 2026 00:54:53 +0000
Message-ID: <561205.c6354755736@nixpkgs.nixlore.dev>
In-Reply-To: <561205@nixpkgs.nixlore.dev>
References: <561205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561205#issuecomment-6354755736
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 561205`
Commit: [`aaae9de239efbed9776f5705a339dfe41d20d7e7`](https://github.com/NixOS/nixpkgs/commit/aaae9de239efbed9776f5705a339dfe41d20d7e7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/aaae9de239efbed9776f5705a339dfe41d20d7e7..pull/561205/head))
Merge: [`00cd38d72d5129e0a43c7fa416d4a2e74eb79042`](https://github.com/NixOS/nixpkgs/commit/00cd38d72d5129e0a43c7fa416d4a2e74eb79042)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39879572801/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yjlkgfgrq94ra9rd1x506iabf006kgrs-python3.14-pinecone-10.0.0-dist \
  /nix/store/m3hp6q5hx26vsagybfa8n9g1568c492k-python3.13-pinecone-10.0.0 \
  /nix/store/z8p797d8aardrw1hn5zsm4jg6k6gpv7z-python3.14-pinecone-10.0.0 \
  /nix/store/yzc0wbr9827jcfan8nfhk4s5wc0xnpfv-python3.13-pinecone-10.0.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sydw9xjvmmrpjip2awkx190pzahwhdfp-python3.14-pinecone-10.0.0-dist \
  /nix/store/zv9zlyyy2n5w8pd604qfb6b81psplcbh-python3.13-pinecone-10.0.0-dist \
  /nix/store/av67l0hbw5h4cfwgw44y4992mz377py9-python3.14-pinecone-10.0.0 \
  /nix/store/g3p520mp4m8ckg0zi4r7c9fhpa2jd03h-python3.13-pinecone-10.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v7pay50b7b9f6rnxc703ghvv62ck68f4-python3.14-pinecone-10.0.0 \
  /nix/store/hsngi2fqqxs80n6v4xmf04mx4dqphl7k-python3.13-pinecone-10.0.0-dist \
  /nix/store/j14l22gpc7b4sawiqczqqdpzwlrci7j4-python3.14-pinecone-10.0.0-dist \
  /nix/store/a57rcazwzssscls3gi668y9hgpw5qy6x-python3.13-pinecone-10.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.pinecone
- python313Packages.pinecone

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.pinecone
- python313Packages.pinecone

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.pinecone
- python314Packages.pinecone

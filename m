From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_dprint:_Fix_build_failure_with_Rust_=E2=89=A5_1?= =?utf-8?q?.89.0?=
Date: Tue, 26 Aug 2025 03:33:33 +0000
Message-ID: <436967.r3153659854@nixpkgs.nixlore.dev>
In-Reply-To: <436967@nixpkgs.nixlore.dev>
References: <436967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436967#pullrequestreview-3153659854
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for both the upstream PR and this one, and for including the references.
The described background and the build results look good to me.
```console
> hydra-check dprint --arch x86_64-linux
Build Status for dprint.x86_64-linux on jobset nixpkgs/trunk
https://hydra.nixos.org/job/nixpkgs/trunk/dprint.x86_64-linux
✖ (Failed)  dprint-0.50.1  2025-08-23  https://hydra.nixos.org/build/305746813
✔           dprint-0.50.1  2025-07-28  https://hydra.nixos.org/build/303513261
✔           dprint-0.50.1  2025-07-15  https://hydra.nixos.org/build/302530281
✔           dprint-0.50.1  2025-07-12  https://hydra.nixos.org/build/302260694
✔           dprint-0.50.0  2025-06-24  https://hydra.nixos.org/build/301114439
✔           dprint-0.50.0  2025-06-18  https://hydra.nixos.org/build/300318668
✔           dprint-0.50.0  2025-05-20  https://hydra.nixos.org/build/298129761
✔           dprint-0.49.1  2025-05-16  https://hydra.nixos.org/build/297283221
✔           dprint-0.49.1  2025-05-05  https://hydra.nixos.org/build/296287493
✔           dprint-0.49.1  2025-04-14  https://hydra.nixos.org/build/294730720
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 436967`
Commit: `7e33e71837bfdd0b8703fb72ad7cd466858a44cd`

---
### `x86_64-linux`

  :white_check_mark: 13 packages built:

- dprint
- dprint-plugins.dprint-plugin-biome
- dprint-plugins.dprint-plugin-dockerfile
- dprint-plugins.dprint-plugin-json
- dprint-plugins.dprint-plugin-jupyter
- dprint-plugins.dprint-plugin-markdown
- dprint-plugins.dprint-plugin-ruff
- dprint-plugins.dprint-plugin-toml
- dprint-plugins.dprint-plugin-typescript
- dprint-plugins.g-plane-malva
- dprint-plugins.g-plane-markup_fmt
- dprint-plugins.g-plane-pretty_graphql
- dprint-plugins.g-plane-pretty_yaml

---
### `aarch64-linux`

  :white_check_mark: 13 packages built:

- dprint
- dprint-plugins.dprint-plugin-biome
- dprint-plugins.dprint-plugin-dockerfile
- dprint-plugins.dprint-plugin-json
- dprint-plugins.dprint-plugin-jupyter
- dprint-plugins.dprint-plugin-markdown
- dprint-plugins.dprint-plugin-ruff
- dprint-plugins.dprint-plugin-toml
- dprint-plugins.dprint-plugin-typescript
- dprint-plugins.g-plane-malva
- dprint-plugins.g-plane-markup_fmt
- dprint-plugins.g-plane-pretty_graphql
- dprint-plugins.g-plane-pretty_yaml

---
### `x86_64-darwin`

  :white_check_mark: 13 packages built:

- dprint
- dprint-plugins.dprint-plugin-biome
- dprint-plugins.dprint-plugin-dockerfile
- dprint-plugins.dprint-plugin-json
- dprint-plugins.dprint-plugin-jupyter
- dprint-plugins.dprint-plugin-markdown
- dprint-plugins.dprint-plugin-ruff
- dprint-plugins.dprint-plugin-toml
- dprint-plugins.dprint-plugin-typescript
- dprint-plugins.g-plane-malva
- dprint-plugins.g-plane-markup_fmt
- dprint-plugins.g-plane-pretty_graphql
- dprint-plugins.g-plane-pretty_yaml

---
### `aarch64-darwin`

  :white_check_mark: 13 packages built:

- dprint
- dprint-plugins.dprint-plugin-biome
- dprint-plugins.dprint-plugin-dockerfile
- dprint-plugins.dprint-plugin-json
- dprint-plugins.dprint-plugin-jupyter
- dprint-plugins.dprint-plugin-markdown
- dprint-plugins.dprint-plugin-ruff
- dprint-plugins.dprint-plugin-toml
- dprint-plugins.dprint-plugin-typescript
- dprint-plugins.g-plane-malva
- dprint-plugins.g-plane-markup_fmt
- dprint-plugins.g-plane-pretty_graphql
- dprint-plugins.g-plane-pretty_yaml

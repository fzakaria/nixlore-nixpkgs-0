From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] dprint: 0.54.0 -> 0.55.1
Date: Thu, 22 Oct 2026 12:39:48 +0000
Message-ID: <577196.r5614257568@nixpkgs.nixlore.dev>
In-Reply-To: <577196@nixpkgs.nixlore.dev>
References: <577196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577196#pullrequestreview-5614257568
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Confirmed the current version still has the problem.
We finally need https://github.com/NixOS/nixpkgs/pull/577184 or https://github.com/NixOS/nixpkgs/pull/576933 to backport.
```console
> nix run github:zimbatm/nix-cacert-scan/cfdb877893f6c926f566c48cfed84b27a00e96f2 -- /nix/store/k4c57irjgbh318c1j9hv0kppb1hikxkf-dprint-0.54.0/
patterns: 309
files=1000 bytes=74784196 findings=1
dprint-0.54.0   /bin/dprint     141 roots       ECC G3,AAA
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 577196`
Commit: `0bdaeac3eac0ba3672b2b8a65f0e756a0bfbe0b8`

---
### `x86_64-linux`

  ✅ 15 packages built:

- dprint
- dprint-plugins.dprint-plugin-json
- dprint-plugins.dprint-plugin-jupyter
- dprint-plugins.dprint-plugin-mago
- dprint-plugins.dprint-plugin-markdown
- dprint-plugins.dprint-plugin-oxc
- dprint-plugins.dprint-plugin-ruff
- dprint-plugins.dprint-plugin-toml
- dprint-plugins.dprint-plugin-typescript
- dprint-plugins.g-plane-malva
- dprint-plugins.g-plane-markup_fmt
- dprint-plugins.g-plane-pretty_graphql
- dprint-plugins.g-plane-pretty_yaml
- dprint-plugins.dprint-plugin-dockerfile
- dprint-plugins.dprint-plugin-biome

---
### `aarch64-linux`

  ✅ 15 packages built:

- dprint
- dprint-plugins.dprint-plugin-biome
- dprint-plugins.dprint-plugin-jupyter
- dprint-plugins.dprint-plugin-mago
- dprint-plugins.dprint-plugin-markdown
- dprint-plugins.dprint-plugin-oxc
- dprint-plugins.dprint-plugin-ruff
- dprint-plugins.dprint-plugin-toml
- dprint-plugins.dprint-plugin-typescript
- dprint-plugins.g-plane-malva
- dprint-plugins.g-plane-markup_fmt
- dprint-plugins.g-plane-pretty_graphql
- dprint-plugins.g-plane-pretty_yaml
- dprint-plugins.dprint-plugin-dockerfile
- dprint-plugins.dprint-plugin-json

---
### `aarch64-darwin`

  ✅ 15 packages built:

- dprint
- dprint-plugins.dprint-plugin-biome
- dprint-plugins.dprint-plugin-dockerfile
- dprint-plugins.dprint-plugin-json
- dprint-plugins.dprint-plugin-jupyter
- dprint-plugins.dprint-plugin-mago
- dprint-plugins.dprint-plugin-markdown
- dprint-plugins.dprint-plugin-oxc
- dprint-plugins.dprint-plugin-ruff
- dprint-plugins.dprint-plugin-toml
- dprint-plugins.dprint-plugin-typescript
- dprint-plugins.g-plane-malva
- dprint-plugins.g-plane-markup_fmt
- dprint-plugins.g-plane-pretty_graphql
- dprint-plugins.g-plane-pretty_yaml

Reviewed-by: kachick <kachick@users.noreply.github.com>

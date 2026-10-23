From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] dprint: use system CA by default
Date: Fri, 23 Oct 2026 08:21:22 +0000
Message-ID: <577677.r5625702909@nixpkgs.nixlore.dev>
In-Reply-To: <577677@nixpkgs.nixlore.dev>
References: <577677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577677#pullrequestreview-5625702909
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```console
> fd --absolute-path --hidden . ./result/bin
/nix/store/ysqmdl5hk1qsdhss5fxdx7fxpz96lpjb-dprint-0.61.1/bin/.dprint-wrapped
/nix/store/ysqmdl5hk1qsdhss5fxdx7fxpz96lpjb-dprint-0.61.1/bin/dprint
```
`/nix/store/ysqmdl5hk1qsdhss5fxdx7fxpz96lpjb-dprint-0.61.1/bin/dprint check` seems worked for some files.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 577677`
Commit: `d960485eb2a50becc9ee7d3849e1090cff998127`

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
- dprint-plugins.dprint-plugin-biome
- dprint-plugins.g-plane-markup_fmt
- dprint-plugins.g-plane-pretty_graphql
- dprint-plugins.g-plane-pretty_yaml
- dprint-plugins.g-plane-malva
- dprint-plugins.dprint-plugin-dockerfile

---
### `aarch64-linux`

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
- dprint-plugins.dprint-plugin-biome
- dprint-plugins.dprint-plugin-dockerfile

---
### `aarch64-darwin` (sandbox=true)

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

---
### `aarch64-darwin` (sandbox=false)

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

---

[Built in this run](https://github.com/kachick/nixpkgs-reviewing-workspace/actions/runs/39920231987) (nixpkgs-review 4.0.0)

Reviewed-by: kachick <kachick@users.noreply.github.com>

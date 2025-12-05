From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua-language-server: 3.15.0 -> 3.16.0
Date: Fri, 05 Dec 2025 11:37:16 +0000
Message-ID: <468063.c3616533883@nixpkgs.nixlore.dev>
In-Reply-To: <468063@nixpkgs.nixlore.dev>
References: <468063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468063#issuecomment-3616533883
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 468063`
Commit: [`9d24975f34df01f9fffe9b0b63483d22fec9f3fc`](https://github.com/NixOS/nixpkgs/commit/9d24975f34df01f9fffe9b0b63483d22fec9f3fc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9d24975f34df01f9fffe9b0b63483d22fec9f3fc..pull/468063/head))
Merge: [`65810ff9d8976f3da0fac0189804058cfbaef8f4`](https://github.com/NixOS/nixpkgs/commit/65810ff9d8976f3da0fac0189804058cfbaef8f4)

Logs: https://github.com/gepbird/nixpkgs-review-gha/actions/runs/19961384306

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-468063-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/qd6173kl6i4rhhbkm8d14xbhdnx8l0p8-lua-language-server-3.16.0 \
  /nix/store/6fdz9l3b5lakps5akgf3q5pc2yvxfqby-lua5.1-llscheck-0.7.0-1 \
  /nix/store/vidcsxnqrz3d7kpim5vrfb813cfckzim-lua5.3-llscheck-0.7.0-1 \
  /nix/store/6nwkxm9ili42bkg28lypdzs4wnlqhg7l-lua5.4-llscheck-0.7.0-1 \
  /nix/store/pxvka89krvix46v636arj4kdxk7cv6p4-lua5.2-llscheck-0.7.0-1 \
  /nix/store/d40jqdhv18c2h4kpq612m73n5cnfz4p5-luajit2.1-llscheck-0.7.0-1 \
  /nix/store/8rg5dzq277p71ghqkniszbsai064chhi-lunarvim-1.4.0 \
  /nix/store/6c70d43zp80hpcq28846rz2a6kxd9dwc-vscode-extension-sumneko-lua-3.15.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-468063-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/8307alq2dqm1k8ss8w0l28bl9hksr6sv-lua-language-server-3.16.0 \
  /nix/store/59dr7xcn470lagix0y6sa7d2dxk575ym-lua5.1-llscheck-0.7.0-1 \
  /nix/store/dxd6sfcpd7jy2bcjdm4ll3gd903js2n3-lua5.3-llscheck-0.7.0-1 \
  /nix/store/y9xq8r22i5jh3001pna8rwbvvrgzwm25-lua5.4-llscheck-0.7.0-1 \
  /nix/store/59yjza2r6qr0hv0q3q9k0cnhz1n88w78-lua5.2-llscheck-0.7.0-1 \
  /nix/store/cqzvndxdal9h6y6vbki3yx0czm36qh8x-luajit2.1-llscheck-0.7.0-1 \
  /nix/store/0dgannwfs608amnf7vkcsskwlzl2ddfg-lunarvim-1.4.0 \
  /nix/store/rhmq7kpnl2zknz22f0rfrg8i30j45vi4-vscode-extension-sumneko-lua-3.15.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-468063-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/gn2dqjm6nn626h3xgn0s8vqskwfiaam1-lua-language-server-3.16.0 \
  /nix/store/p4gs5zfmnx16bvg4mxlafxx4bxqc0a6i-lua5.1-llscheck-0.7.0-1 \
  /nix/store/4icgpxpf9izxwf6s6lzbvzlmrfrp94gj-lua5.3-llscheck-0.7.0-1 \
  /nix/store/lj8rh04yv8n99b8wbdhmppq07w4vyp5r-lua5.4-llscheck-0.7.0-1 \
  /nix/store/hghnl4lyh1cgy4sb1n89ybmh0vzij2wk-luajit2.1-llscheck-0.7.0-1 \
  /nix/store/a3jf8gpdkjs9ajhncrgw8nr9pynca50n-lua5.2-llscheck-0.7.0-1 \
  /nix/store/mdc3yqgdiv09wvx5z77qliwh7fkv6cr6-lunarvim-1.4.0 \
  /nix/store/nb848nw0snh7953s45anz7cm3s89649g-vscode-extension-sumneko-lua-3.15.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-468063-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/xd11ngfnrz561jmidbl12jjxx3avrsv6-lua-language-server-3.16.0 \
  /nix/store/7apkjwx0fdmfkzd3207p0p9m92rdfans-lua5.1-llscheck-0.7.0-1 \
  /nix/store/jn1nk8m3i6pj17ji7z29x4n2kfbg6wgk-lua5.3-llscheck-0.7.0-1 \
  /nix/store/n7s9xnhdpfh1vqni471a57k4zl5fm50m-lua5.4-llscheck-0.7.0-1 \
  /nix/store/kqdnn2r8rgspkz762b4qwmdi3xfw6s78-luajit2.1-llscheck-0.7.0-1 \
  /nix/store/wczmbs82d4ysax6iv87niw00ll1bvp2h-lua5.2-llscheck-0.7.0-1 \
  /nix/store/c0a77w0fkixjrwaja9d9ka7n10c7pbrj-lunarvim-1.4.0 \
  /nix/store/0id2a10zz142wp50z7yk30j2833yvwgn-vscode-extension-sumneko-lua-3.15.0
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- lua-language-server
- lua51Packages.llscheck
- luaPackages.llscheck (lua52Packages.llscheck)
- lua53Packages.llscheck
- lua54Packages.llscheck
- luajitPackages.llscheck
- lunarvim
- vscode-extensions.sumneko.lua

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- lua-language-server
- lua51Packages.llscheck
- luaPackages.llscheck (lua52Packages.llscheck)
- lua53Packages.llscheck
- lua54Packages.llscheck
- luajitPackages.llscheck
- lunarvim
- vscode-extensions.sumneko.lua

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 8 packages built:

- lua-language-server
- lua51Packages.llscheck
- luaPackages.llscheck (lua52Packages.llscheck)
- lua53Packages.llscheck
- lua54Packages.llscheck
- luajitPackages.llscheck
- lunarvim
- vscode-extensions.sumneko.lua

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 8 packages built:

- lua-language-server
- lua51Packages.llscheck
- luaPackages.llscheck (lua52Packages.llscheck)
- lua53Packages.llscheck
- lua54Packages.llscheck
- luajitPackages.llscheck
- lunarvim
- vscode-extensions.sumneko.lua

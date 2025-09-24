From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] extractpdfmark: link with iconv explicitly on Darwin
Date: Wed, 24 Sep 2025 01:08:18 +0000
Message-ID: <445598.c3326063628@nixpkgs.nixlore.dev>
In-Reply-To: <445598@nixpkgs.nixlore.dev>
References: <445598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445598#issuecomment-3326063628
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 445598`
Commit: [`fee2f05dff3b02bd37c108f821d9e41cb6ca0ca1`](https://github.com/NixOS/nixpkgs/commit/fee2f05dff3b02bd37c108f821d9e41cb6ca0ca1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fee2f05dff3b02bd37c108f821d9e41cb6ca0ca1..pull/445598/head))
Merge: [`ca31f93c308ad037b1e41c75245ce712e2a2e19a`](https://github.com/NixOS/nixpkgs/commit/ca31f93c308ad037b1e41c75245ce712e2a2e19a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/17962653461

Download packages from cache:

- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-445598-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x8p88aw4x2hss4kglanmrjabqwmz7i1b-asciidoc-full-with-plugins-10.2.1 \
  /nix/store/sfh301yh837wl4nm95ynkqb7hjb1q4i5-asciidoc-full-with-plugins-10.2.1-dist \
  /nix/store/wn0cnny9vgvya6bbbxd38xfrc8wmbr2s-asciidoc-full-10.2.1 \
  /nix/store/p83fi9vcw6gdy7w6r8kqg983rmg4vprs-asciidoc-full-10.2.1-dist \
  /nix/store/zzwq4b87mm2myp8djvg9gfkzfa3kw93m-extractpdfmark-1.1.1 \
  /nix/store/vjw4xmgmw2wma1x4b2j4m5lgw5l7cwzj-lilypond-2.25.27 \
  /nix/store/fjzrfy134v0sf9ymy6yaw8582hvc5zik-lilypond-2.25.27 \
  /nix/store/i84mdbqy0qdgpvw9gcg899axxn0lfkwg-lilypond-2.24.4 \
  /nix/store/5q4l3xv20ndmy6qxg1knqvj22j4f6ax8-lilypond-2.24.4 \
  /nix/store/w7ghgggwwkl0n89a7krjm6jswpn3z57g-python3.12-jianpu-ly-1.863 \
  /nix/store/ndy95cs1va4431s9s82hmdx26gdic9vq-python3.12-jianpu-ly-1.863-dist \
  /nix/store/hiv1f581xd4zs8br1i0mhrw21ls4pf10-python3.13-jianpu-ly-1.863 \
  /nix/store/63g4nwaly7bfqj8ndl504vjbwynvw06s-python3.13-jianpu-ly-1.863-dist \
  /nix/store/vs2kzaiv3m3iqryzd5kzbda30w957x42-rep-0.2.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-445598-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vp21kd222s6s8lvpq9ac9k3mqv37wjgp-asciidoc-full-10.2.1 \
  /nix/store/z621nlb361qjpshx92m5faww3wmb6vz6-asciidoc-full-with-plugins-10.2.1 \
  /nix/store/acqnabfphwfwzaxwd8zpqcxs47mvqvcx-asciidoc-full-with-plugins-10.2.1-dist \
  /nix/store/4xsnj995j6ybihkdi38fxm9vhr7p2k21-asciidoc-full-10.2.1-dist \
  /nix/store/5gazrbs11kpp26gs4nhs0z5d0f9w6c7c-extractpdfmark-1.1.1 \
  /nix/store/afymnjnvd958wv5q0p6xhranw1x7vlxq-lilypond-2.24.4 \
  /nix/store/zni7q999q6d04n1k43j8nxjjc0yilyan-lilypond-2.25.27 \
  /nix/store/zb8clyivq4im3xqwnn546pdlasmdy023-lilypond-2.25.27 \
  /nix/store/6c942mz77zjs2r1381wjfq8zznn4ylqm-lilypond-2.24.4 \
  /nix/store/awh7avkayifqvizzfd05rj11pb1wv5w7-python3.12-jianpu-ly-1.863 \
  /nix/store/knvr3sv6grcql1bg874a5fl9fhnjckwv-python3.12-jianpu-ly-1.863-dist \
  /nix/store/scnwwmvmass0yj8v1sc5azjwskszs9fv-python3.13-jianpu-ly-1.863 \
  /nix/store/ir8ncnf9w7d46xwvffpa7qidpmgj8bln-python3.13-jianpu-ly-1.863-dist \
  /nix/store/gjvla8d06di34dp68wgsia5rzxxnsdhg-rep-0.2.2
```
---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 14 packages built:

- asciidoc-full
- asciidoc-full-with-plugins
- asciidoc-full-with-plugins.dist
- asciidoc-full.dist
- extractpdfmark
- rep (kakounePlugins.rep)
- lilypond
- lilypond-unstable
- lilypond-unstable-with-fonts
- lilypond-with-fonts
- python312Packages.jianpu-ly
- python312Packages.jianpu-ly.dist
- python313Packages.jianpu-ly
- python313Packages.jianpu-ly.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 14 packages built:

- asciidoc-full
- asciidoc-full-with-plugins
- asciidoc-full-with-plugins.dist
- asciidoc-full.dist
- extractpdfmark
- rep (kakounePlugins.rep)
- lilypond
- lilypond-unstable
- lilypond-unstable-with-fonts
- lilypond-with-fonts
- python312Packages.jianpu-ly
- python312Packages.jianpu-ly.dist
- python313Packages.jianpu-ly
- python313Packages.jianpu-ly.dist

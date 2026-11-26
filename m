From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tree-sitter-c-sharp: 0.23.5 -> 0.24.0
Date: Thu, 26 Nov 2026 04:23:18 +0000
Message-ID: <592777.c7182550399@nixpkgs.nixlore.dev>
In-Reply-To: <592777@nixpkgs.nixlore.dev>
References: <592777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592777#issuecomment-7182550399
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592777`
Commit: [`887d0f04b236a5abc0c76e5361b727b6c2d4fd66`](https://github.com/NixOS/nixpkgs/commit/887d0f04b236a5abc0c76e5361b727b6c2d4fd66) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/887d0f04b236a5abc0c76e5361b727b6c2d4fd66..pull/592777/head))
Merge: [`fbd9f4d32015ab93059b370ead6c2b7fd3bd5955`](https://github.com/NixOS/nixpkgs/commit/fbd9f4d32015ab93059b370ead6c2b7fd3bd5955)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45753345279/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/whg7d7l4fgqi3h30ig1i42b7rxj6y1ak-posting-2.11.2-dist \
  /nix/store/ai4fwsc1d63j3dzyyzpjchqjqddc56h1-python3.14-textual-fastdatatable-0.19.3 \
  /nix/store/64kmlplkxcwkwyv1f38np58rc4mkaqm0-python3.13-textual-fastdatatable-0.19.3-dist \
  /nix/store/cpvrnnigr7bnynmssk3hfc8rndq1iykz-python3.13-tree-sitter-c-sharp-0.24.0 \
  /nix/store/amkkslr0hl0yadq8vwzbk1yq5zymsvpx-python3.14-textual-textarea-0.18.5 \
  /nix/store/6gkjrvl59qprkllf427psyvd0dd8aa60-jiratui-1.19.0 \
  /nix/store/4r5ahg6asf294q610x2nyavlabsrkgbl-python3.13-tree-sitter-c-sharp-0.24.0-dist \
  /nix/store/sgp6sa4wf090xv5b2jkzn77jkdnk0f52-harlequin-2.17.0 \
  /nix/store/k3bcn9i2n09ybh1kccw5sca018gxw9vc-posting-2.11.2 \
  /nix/store/0f6amky5g2d1m5km9f4dv7l84s7by3ak-python3.13-textual-textarea-0.18.5-dist \
  /nix/store/7dhwnkarc46dp72fbzc1h8dpf3yibsag-harlequin-2.17.0-dist \
  /nix/store/5dg89plk48dsfj9ilplrmf36lp5jnkli-jiratui-1.19.0-dist \
  /nix/store/a3q47hz52l6190sc0x92rf729qj0pg64-python3.14-textual-textarea-0.18.5-dist \
  /nix/store/xmg7ascxqq9n7g3v6y3dmrr4zwic7xha-python3.14-textual-fastdatatable-0.19.3-dist \
  /nix/store/c2jkb7qhi541lymzzgq7dga9s4sj2l43-python3.14-tree-sitter-c-sharp-0.24.0-dist \
  /nix/store/is2q3cnsdmskw1qyrqwr1lwngpwycff3-sqlit-tui-1.6.5 \
  /nix/store/rwyfjx2d1hrr9yvckmxmxyq639gmzqda-sqlit-tui-1.6.5-dist \
  /nix/store/nkz8hchrza6aasm43bkc47hx6xv0m0bi-python3.14-tree-sitter-c-sharp-0.24.0 \
  /nix/store/7nnm731wva3wcbixh6fkzvhnivzx7ldd-python3.13-textual-fastdatatable-0.19.3 \
  /nix/store/cc9snahh9qsc7zknhs9vzmkrc3ifd71k-python3.13-textual-textarea-0.18.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pndbxjk2php8660xsampzd6cq6jxf840-python3.13-tree-sitter-c-sharp-0.24.0-dist \
  /nix/store/0kp7hz1waxjr0wkvck8f54mx6i5nhwxy-python3.14-textual-textarea-0.18.5-dist \
  /nix/store/6azqql6kmf8mlc5bcwc4ircwdqv7a7k1-sqlit-tui-1.6.5-dist \
  /nix/store/2gj1kyav7fwkx7kjw0kydkw1hrfw5fz5-python3.13-textual-textarea-0.18.5 \
  /nix/store/xvbqas8daal7wxs78h5yd84d0g33qnly-python3.13-tree-sitter-c-sharp-0.24.0 \
  /nix/store/m41allh9w8mrjyglgppnlnf2z3ijcwj4-python3.14-tree-sitter-c-sharp-0.24.0-dist \
  /nix/store/6cfcg48s36wggzakwcsy25xfxj787wzn-sqlit-tui-1.6.5 \
  /nix/store/vhhksqjj81ly9a6xs3j71jwzljgv110n-python3.13-textual-fastdatatable-0.19.3-dist \
  /nix/store/8fwnw5phrl2m2knaar5a9a86d9i7gbqn-harlequin-2.17.0-dist \
  /nix/store/1223z3w3n9p5fmf21a1dfb3ssrmq7r0c-jiratui-1.19.0 \
  /nix/store/yls7jjyaq7gc43z1dbsj7fyhp8d0ysxl-python3.14-tree-sitter-c-sharp-0.24.0 \
  /nix/store/fnfgsm5m3nnc3azbb0zi55ry469zdv8x-python3.14-textual-textarea-0.18.5 \
  /nix/store/ym93jylcn1b932zbxdvisbpbpzfn6qp2-python3.14-textual-fastdatatable-0.19.3 \
  /nix/store/07wqc4ap7szx0y2zcryjmh8dhqgpiwc6-harlequin-2.17.0 \
  /nix/store/fm3c5dg1i704ihxb05vzd8dw8q73bw66-python3.14-textual-fastdatatable-0.19.3-dist \
  /nix/store/hxn5b6k8qh2y4zpfrb1y0q4q43rmhvbh-posting-2.11.2 \
  /nix/store/y5fkhfpihln0vfn08j3alr5wsk1c9js9-python3.13-textual-textarea-0.18.5-dist \
  /nix/store/ks0vvsv9jcnsbqr1lgl7swv2g0d88vkp-jiratui-1.19.0-dist \
  /nix/store/z7hqkbszjr76cg6jwgn6zlxqginabbr2-python3.13-textual-fastdatatable-0.19.3 \
  /nix/store/mz8q0fgrsxck3vdfvmxg57a13349f0i5-posting-2.11.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8283mym54dvwbms5mj9lhhqilfmi4l32-posting-2.11.2 \
  /nix/store/8cdncaygh8ipr1c1v837fhazjs7pkjr7-jiratui-1.19.0-dist \
  /nix/store/vwaylk486mc88alfz125rmfqq7ih72j0-python3.14-textual-fastdatatable-0.19.3-dist \
  /nix/store/ndqaqbav2v17a3kr6bx6wml8gvrrgpg7-harlequin-2.17.0-dist \
  /nix/store/dz24pjya6ygcxcmpa95r5vrf43ci6y91-python3.13-tree-sitter-c-sharp-0.24.0-dist \
  /nix/store/59hsjscrf52fgb4kshjx2xhs90a3mqcc-python3.13-textual-textarea-0.18.5-dist \
  /nix/store/bvcb46j2svwb1jfpzkdpry7k440g6lyx-python3.14-tree-sitter-c-sharp-0.24.0-dist \
  /nix/store/2iyzwksjqsvjkka2ygwnqw42y5ykxq70-posting-2.11.2-dist \
  /nix/store/142pz5li6shvz8kg075rkg9n77v3sd8g-python3.14-textual-textarea-0.18.5-dist \
  /nix/store/jjl7kxzvwrsgdm5qkgw9598qhc5j9dia-python3.14-tree-sitter-c-sharp-0.24.0 \
  /nix/store/h3zwfqi7ra5b8jyj2k3gr4rn7i9z6amf-python3.14-textual-fastdatatable-0.19.3 \
  /nix/store/g6qa85qfgyvk8vazha5lwq88r6zm80iy-harlequin-2.17.0 \
  /nix/store/ncnkfhi4njfjl62q5n84l791nk3xpgqv-python3.13-textual-textarea-0.18.5 \
  /nix/store/07q4a20wfvarkbbblx67zja4xffqsvp9-sqlit-tui-1.6.5 \
  /nix/store/q0s8rhy87lwd70m354j9gs71f403wp0p-python3.13-textual-fastdatatable-0.19.3 \
  /nix/store/ljv5vbp20hk1dm9y4bk120ky8n1mg37l-python3.13-tree-sitter-c-sharp-0.24.0 \
  /nix/store/821ivr7cp88dn21wz0zfl7v583as7rmj-sqlit-tui-1.6.5-dist \
  /nix/store/f4x4nia07zncfc3yqrz41gxniphfnc9z-jiratui-1.19.0 \
  /nix/store/3f1h263amsy3vqy3anygzg4y4bmc2wjr-python3.13-textual-fastdatatable-0.19.3-dist \
  /nix/store/9kb76lybmngzf310y0d32n1qzavgr574-python3.14-textual-textarea-0.18.5
```
---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- posting
- jiratui
- python313Packages.textual-textarea
- python313Packages.tree-sitter-c-sharp
- python314Packages.textual-fastdatatable
- python314Packages.textual-textarea
- python314Packages.tree-sitter-c-sharp
- python313Packages.textual-fastdatatable
- harlequin
- sqlit-tui

---
### `aarch64-linux`

  :white_check_mark: 10 packages built:

- posting
- jiratui
- python313Packages.textual-textarea
- python313Packages.tree-sitter-c-sharp
- python314Packages.textual-fastdatatable
- python314Packages.textual-textarea
- python314Packages.tree-sitter-c-sharp
- python313Packages.textual-fastdatatable
- harlequin
- sqlit-tui

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 10 packages built:

- harlequin
- jiratui
- posting
- python313Packages.textual-fastdatatable
- python313Packages.textual-textarea
- python313Packages.tree-sitter-c-sharp
- python314Packages.textual-fastdatatable
- python314Packages.textual-textarea
- python314Packages.tree-sitter-c-sharp
- sqlit-tui

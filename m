From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rnnoise-plugin: 1.10 -> 1.22
Date: Tue, 24 Nov 2026 04:36:05 +0000
Message-ID: <592258.c7122168295@nixpkgs.nixlore.dev>
In-Reply-To: <592258@nixpkgs.nixlore.dev>
References: <592258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592258#issuecomment-7122168295
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592258`
Commit: [`8f07aab55c9bcdf29de6dcbda9f1e8dda27f3ed8`](https://github.com/NixOS/nixpkgs/commit/8f07aab55c9bcdf29de6dcbda9f1e8dda27f3ed8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8f07aab55c9bcdf29de6dcbda9f1e8dda27f3ed8..pull/592258/head))
Merge: [`8033f8b4920e7891938826f3e0fbae2b7c596015`](https://github.com/NixOS/nixpkgs/commit/8033f8b4920e7891938826f3e0fbae2b7c596015)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45326481812/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r3hs1bc8mcqm35c8mz5s9klz1agx04gx-rnnoise-plugin-1.22 \
  /nix/store/yx19b1l56dwisa5p94hwald63v9h3wjm-rnnoise-plugin-1.22-ladspa \
  /nix/store/jj0ahfdv1b03y4nmbx0ys8bkpf9mcpv8-rnnoise-plugin-1.22-vst3 \
  /nix/store/7wyq8c56lpicq0fh1ykg5wpjv6nj07rx-rnnoise-plugin-1.22-lv2 \
  /nix/store/rmb7icmc02krdgh2abpns2y84xg59sjz-rnnoise-plugin-1.22-lxvst
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7xvrj1sfaxd7k32d7v4x7ys7rhks7v14-rnnoise-plugin-1.22 \
  /nix/store/f4if2mh1xvmlqmyqjd0raq4gpwd258i8-rnnoise-plugin-1.22-lv2 \
  /nix/store/rlcvg526dc7cmx7xal9c3vsby02b2864-rnnoise-plugin-1.22-vst3 \
  /nix/store/r2j62lnk18nmz2ibfiqfpn808k4afg8g-rnnoise-plugin-1.22-ladspa \
  /nix/store/pzjpih70xw066pbcpm6hnzjsck2ygcrv-rnnoise-plugin-1.22-lxvst
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rnnoise-plugin

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rnnoise-plugin

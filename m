From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libstatgrab: 0.92.1 -> 0.92.2
Date: Fri, 27 Nov 2026 06:05:35 +0000
Message-ID: <593372.c7211209024@nixpkgs.nixlore.dev>
In-Reply-To: <593372@nixpkgs.nixlore.dev>
References: <593372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593372#issuecomment-7211209024
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593372`
Commit: [`b042e6ae6b84a338c5bbd7b5abd9add71b5c1ca1`](https://github.com/NixOS/nixpkgs/commit/b042e6ae6b84a338c5bbd7b5abd9add71b5c1ca1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b042e6ae6b84a338c5bbd7b5abd9add71b5c1ca1..pull/593372/head))
Merge: [`10bd8946296f47d31282248e22fc4f02e6962840`](https://github.com/NixOS/nixpkgs/commit/10bd8946296f47d31282248e22fc4f02e6962840)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45948862373/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fzhxha1v381svfwm1wj2zflka5azvp7h-statgrab-0.1.3-doc \
  /nix/store/zj2y0fcgpy0a84h4s2x6qdk37wfqr0kq-python3.13-pystatgrab-0.7.3 \
  /nix/store/x4yylsvzr0bh6w4bkrdik2ph867n39mb-python3.13-pystatgrab-0.7.3-dist \
  /nix/store/18vgndi4w64rpal5khhl30rahw37pi7i-statgrab-0.1.3 \
  /nix/store/2m7k7hw3spdmcn6w5nwn0c0d0s5jah9k-python3.14-pystatgrab-0.7.3 \
  /nix/store/lxadjgyvibd78qz3gphgi1qpmhkv1fkf-libstatgrab-0.92.2 \
  /nix/store/cjbx8191v5qbfyw9qlbn9dgns8yc62dj-lxqt-panel-2.5.1 \
  /nix/store/wnh38gn9hnyis3950h6isbifn5j009bk-check-pkg-config-libstatgrab \
  /nix/store/84ssy1rm58qqlg3jr79xsyj8zyjjvnaz-python3.14-pystatgrab-0.7.3-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fwfk8z8n6kslxby0s1yd2sz22lryyris-lxqt-panel-2.5.1 \
  /nix/store/2vqw1kw64l55jr1g7fnsdgs10x6pg88w-statgrab-0.1.3-doc \
  /nix/store/ni6dv9fi30asr0yqvd0l86yi8swcjchg-check-pkg-config-libstatgrab \
  /nix/store/5bx980pic777s5iyffyhys6kccsm6p5w-python3.14-pystatgrab-0.7.3 \
  /nix/store/5vbzamz3nx9y5b6sy4s7qr953n3qqljj-statgrab-0.1.3 \
  /nix/store/gvlbanr1ywwzc0bhybyfy3yyrdrcz0fx-python3.14-pystatgrab-0.7.3-dist \
  /nix/store/2k20invx48k7cy2py1pqc3v8733a8xbn-python3.13-pystatgrab-0.7.3-dist \
  /nix/store/xb1h332il06f7m8jppywacmc0bczl40s-libstatgrab-0.92.2 \
  /nix/store/bmpnfnnlvvavijyn5dmd6k8p6n0xmdj6-python3.13-pystatgrab-0.7.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j0r905ykxwx6vg8f242acvj7fgd21yji-python3.13-pystatgrab-0.7.3-dist \
  /nix/store/yh50iiy1q45qprzj6sqwbf1apmm5qmdw-python3.14-pystatgrab-0.7.3 \
  /nix/store/78r8ghmzwvsfsm4dr6wp943rzjn7j5l1-libstatgrab-0.92.2 \
  /nix/store/i44xdx3b2r9dgypd29s13jwzxznymb3j-check-pkg-config-libstatgrab \
  /nix/store/y9dvyqs1hadvhw9s5by4jvkxq9m67j8p-statgrab-0.1.3-doc \
  /nix/store/nrcxpk051zlcyqln0im4xyq8lw5fh6v9-statgrab-0.1.3 \
  /nix/store/ff1f8pmhyx1kc3jrxlk73c7ypdafdg5b-python3.14-pystatgrab-0.7.3-dist \
  /nix/store/fkdnyik4x44gy3f887v2s159vl8cb3qs-python3.13-pystatgrab-0.7.3
```
---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :white_check_mark: 6 packages built:

- libstatgrab
- python313Packages.pystatgrab
- python314Packages.pystatgrab
- tests.pkg-config.defaultPkgConfigPackages.libstatgrab
- haskellPackages.statgrab
- lxqt.lxqt-panel

---
### `aarch64-linux`

  :fast_forward: 1 package blacklisted:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :white_check_mark: 6 packages built:

- libstatgrab
- python313Packages.pystatgrab
- python314Packages.pystatgrab
- tests.pkg-config.defaultPkgConfigPackages.libstatgrab
- haskellPackages.statgrab
- lxqt.lxqt-panel

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 1 package blacklisted:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :white_check_mark: 5 packages built:

- haskellPackages.statgrab
- libstatgrab
- python313Packages.pystatgrab
- python314Packages.pystatgrab
- tests.pkg-config.defaultPkgConfigPackages.libstatgrab

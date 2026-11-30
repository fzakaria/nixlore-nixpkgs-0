From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fasttransform: 0.0.5 -> 0.0.6
Date: Mon, 30 Nov 2026 04:31:23 +0000
Message-ID: <595354.c7268849200@nixpkgs.nixlore.dev>
In-Reply-To: <595354@nixpkgs.nixlore.dev>
References: <595354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595354#issuecomment-7268849200
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595354`
Commit: [`dee445cb798cdacaaf8e12702a1ba37b6ffd5c1a`](https://github.com/NixOS/nixpkgs/commit/dee445cb798cdacaaf8e12702a1ba37b6ffd5c1a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dee445cb798cdacaaf8e12702a1ba37b6ffd5c1a..pull/595354/head))
Merge: [`3a102b0b33133fc411ddea40f464205bb8f1ff25`](https://github.com/NixOS/nixpkgs/commit/3a102b0b33133fc411ddea40f464205bb8f1ff25)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46353122255/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pbblrwmfk7b6bqw0ky1qcrp23l1r2j6a-python3.13-fastai-2.8.12 \
  /nix/store/38yxlsq57l2p8bqmn0lmnj70jp0in4cq-python3.14-fastai-2.8.12 \
  /nix/store/4dr1b8l4f7wgfsijgbdba20m9p55aypd-python3.13-fastai-2.8.12-dist \
  /nix/store/6i27bng0jpas0bfj5x8igq2x74l020bq-python3.14-fasttransform-0.0.6 \
  /nix/store/5pdb4lmh42cir9m2q3w9bcdflfw228vc-python3.14-fastai-2.8.12-dist \
  /nix/store/rp8kwilm8xhh2apanx6pkax1phk0qk5d-python3.13-fasttransform-0.0.6 \
  /nix/store/sn8x12kqx5h3r5fd5fxrmachx5l6k1f7-python3.14-fasttransform-0.0.6-dist \
  /nix/store/yvrnyisnwnrsyv4r3nkz14dsri849dqn-python3.13-fasttransform-0.0.6-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z78y6h1qvcj6z5v9wavbcv0qb7r4p3dd-python3.13-fasttransform-0.0.6-dist \
  /nix/store/n082gipy9kg6jcrizimbfld8m95fmzha-python3.14-fastai-2.8.12-dist \
  /nix/store/gmdpabq324aihprbiiinlr8as4smqpw1-python3.14-fasttransform-0.0.6-dist \
  /nix/store/53fdsw40qnk60qnr7pdx6zh4i7sifqjf-python3.13-fastai-2.8.12-dist \
  /nix/store/n57apl7vpzdc50rv7436xvk3n65gdj1z-python3.14-fasttransform-0.0.6 \
  /nix/store/454whvpki98g2rf1lcg9s10c9xvd52s7-python3.13-fastai-2.8.12 \
  /nix/store/016w41hi6x8g6bwkrppjjjz52rpzsb03-python3.14-fastai-2.8.12 \
  /nix/store/jfa9gnpayf7wf63sq51p2hwanhka32c9-python3.13-fasttransform-0.0.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hk6wfidjc6ihrc4gv1z12gavy7m1h0z6-python3.14-fasttransform-0.0.6 \
  /nix/store/4vjmsnn148k41psgpbx0nlskyz1hs4s1-python3.13-fasttransform-0.0.6 \
  /nix/store/h6llishp482qrrrl2fdyff8a6dnkyl05-python3.13-fastai-2.8.12-dist \
  /nix/store/z952rsqwa02s5l1ncji87mkdybksm4gn-python3.14-fastai-2.8.12-dist \
  /nix/store/0p30msi22waddr4dcjcg37qh5q6iizgv-python3.13-fastai-2.8.12 \
  /nix/store/f4jw2zd3zqqand1pz3q80y7m7zapzwkz-python3.13-fasttransform-0.0.6-dist \
  /nix/store/zg4yq2sczbxmqngg5hbg1i0viw8rm1xw-python3.14-fasttransform-0.0.6-dist \
  /nix/store/wk5wf95lbk6x8mmcrf7k1dzsd383cl5d-python3.14-fastai-2.8.12
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.fasttransform
- python314Packages.fasttransform
- python313Packages.fastai
- python314Packages.fastai

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.fasttransform
- python314Packages.fasttransform
- python314Packages.fastai
- python313Packages.fastai

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python313Packages.fastai
- python313Packages.fasttransform
- python314Packages.fastai
- python314Packages.fasttransform

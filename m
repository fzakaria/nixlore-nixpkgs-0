From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydocket: 0.28.0 -> 0.31.0
Date: Sun, 22 Nov 2026 08:47:05 +0000
Message-ID: <591599.c7076734432@nixpkgs.nixlore.dev>
In-Reply-To: <591599@nixpkgs.nixlore.dev>
References: <591599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591599#issuecomment-7076734432
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591599`
Commit: [`678ef6c2f3569180f34d6da96ae8068de24f748b`](https://github.com/NixOS/nixpkgs/commit/678ef6c2f3569180f34d6da96ae8068de24f748b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/678ef6c2f3569180f34d6da96ae8068de24f748b..pull/591599/head))
Merge: [`cbf537636184ba6955e9c37b8b6ba0dcbdf2a78a`](https://github.com/NixOS/nixpkgs/commit/cbf537636184ba6955e9c37b8b6ba0dcbdf2a78a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45000584453/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yvxj8cymqlijgd81xpb06dadir01x4r6-python3.14-pydocket-0.31.0 \
  /nix/store/lz5a1a1sfjna4smz7jik4gnd93c1mnzf-mcp-clickhouse-0.6.0 \
  /nix/store/j4gw2wgkgrlizgycdydy5cngfq8ln332-pdf-mcp-1.21.0-dist \
  /nix/store/rhzahph0ar56569l8ca35kfpa0x32jky-python3.14-prefect-3.9.4 \
  /nix/store/7ax3iwbprawzkzdaw495gj87vnqx9d8k-music-assistant-2.10.12 \
  /nix/store/rh7j5b9zs982sn99rw3khqllwg2nc51l-mcp-clickhouse-0.6.0-dist \
  /nix/store/ycm7qpk716lmalyw901rdpc124xzsfk6-mcp-nixos-3.0.2 \
  /nix/store/j9ggy1rclkzhnh9g8pq67cbfx3im1hl8-pdf-mcp-1.21.0 \
  /nix/store/n0qm17znh4hmdcga30h1lazqd8x1678a-hindsight-api-slim-1.2.1-dist \
  /nix/store/iv48h1l78lahkbjiwgnc6mndrdyf0m86-python3.14-prefect-3.9.4 \
  /nix/store/skva864cblc314ljx324sqgfnbf79lb6-powerview-2026.2.1 \
  /nix/store/y3yxvpjaq04h6g3qcii81sixahw1lxg2-hindsight-api-slim-1.2.1 \
  /nix/store/i0nbarx7l4l889m0gc8blc1mxadsff0b-python3.13-prefect-3.9.4-dist \
  /nix/store/g2vqr4snmm4g0rcirrnbypj4db30rzli-python3.13-pydocket-0.31.0-dist \
  /nix/store/wdaqp54ln7h6g825lpqg5qinl4s8gg6p-mcp-nixos-3.0.2-dist \
  /nix/store/97hh26xpkvbfgk01isg8qw266lv9igml-python3.13-prefect-3.9.4 \
  /nix/store/4s3kay71634m9rkygdf2hqf57f2hbry5-powerview-2026.2.1-dist \
  /nix/store/jqiwysnkwvflv6g4d76cadlwsy86n2j7-python3.14-pydocket-0.31.0-dist \
  /nix/store/ldhh83a5z9s8f2m7r4qcrab0vhlcmzx8-music-assistant-2.10.12-dist \
  /nix/store/4irbxjh75cq5k58gf90jd6jyqa90c6a1-python3.14-prefect-3.9.4-dist \
  /nix/store/i0aigv9v9mcy6xiksd5mz1fx0jsjiahv-python3.13-pydocket-0.31.0 \
  /nix/store/9sbz9rp8vf2pfnvhryywzaxyyfq26gns-python3.14-prefect-3.9.4-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v4nyd39d97p4n87h1rbn4v87ka74s87y-powerview-2026.2.1 \
  /nix/store/zrzy959l7avpjfzdmmm4qa64w436mpq7-music-assistant-2.10.12 \
  /nix/store/bxwh831jmqmysm631fzpky85pi81gkdj-powerview-2026.2.1-dist \
  /nix/store/9jiy533kx4wz1jf3z8am6lgg788j9a8k-python3.14-pydocket-0.31.0-dist \
  /nix/store/7pm6xld4f0n00d9crixa221gr0z7hwqp-python3.13-pydocket-0.31.0 \
  /nix/store/i5cc6dxfah6qkxrps41xam9rvmk4qvww-mcp-nixos-3.0.2 \
  /nix/store/2nyjscvfyd4dr5y1jrsgk19cz9bwdmsd-python3.14-prefect-3.9.4-dist \
  /nix/store/1iqgig5mp6xfq4aly1yxz6nspk6yayqw-python3.14-pydocket-0.31.0 \
  /nix/store/i806ipxkwh8pv7bgfkdvi6m31211548b-hindsight-api-slim-1.2.1 \
  /nix/store/77bfl3z4faz7285dgd3is8mxkid8k2gp-python3.14-prefect-3.9.4-dist \
  /nix/store/cbpbbzy9mbnklrdb92933by0yj8ikzki-pdf-mcp-1.21.0 \
  /nix/store/r2jilksn0kdx42bjkqff4iylnmihb6ps-hindsight-api-slim-1.2.1-dist \
  /nix/store/mndgnpb8wv55ic28zhvkhwysndlpqrrk-python3.13-prefect-3.9.4 \
  /nix/store/yimpqyndvwmc3qbc909i0qgp8bi500sp-music-assistant-2.10.12-dist \
  /nix/store/v7nbd6xkp27caksbqzd4a3ybwnwmh3y1-mcp-clickhouse-0.6.0 \
  /nix/store/yjhllqgcqkhj0r581j09rgql0fri7vqf-python3.13-pydocket-0.31.0-dist \
  /nix/store/sh21psxnq4hb8lxvlpkrc07wz3v4qy33-mcp-clickhouse-0.6.0-dist \
  /nix/store/9imp3bs2ak88p85xxwc1vjg3qvrwfl62-python3.13-prefect-3.9.4-dist \
  /nix/store/5aajypfvyrhln4f8rqcimbkv6ipx4yqr-python3.14-prefect-3.9.4 \
  /nix/store/q94i963kvc734ss3krs667n45csn26mb-pdf-mcp-1.21.0-dist \
  /nix/store/dxmcrz60mar8bk97y5vwa5r70l14vmfr-python3.14-prefect-3.9.4 \
  /nix/store/nr9sxbar2lk7z70fd2a9bmwfkxn54nzw-mcp-nixos-3.0.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dwf0ammcczr6vx337gbqrifh4frv8sqz-hindsight-api-slim-1.2.1 \
  /nix/store/39jvprgbjkda89avq8zn6kln9gz0ky33-hindsight-api-slim-1.2.1-dist \
  /nix/store/y1dr0qx33d397gw7fbmbz3bg2c8q1sq4-python3.13-pydocket-0.31.0 \
  /nix/store/y4pwkcw20kx5cdjm35sb0hqaip97iasb-powerview-2026.2.1-dist \
  /nix/store/gncpx3x10s1g2d5kxijfzdym4ax26383-mcp-nixos-3.0.2-dist \
  /nix/store/28clrw57cv29blgwi6ir71k0wwfznr0g-python3.13-prefect-3.9.4-dist \
  /nix/store/f7rg6kwidyk54qsaj28a4yffl2s8m8qk-pdf-mcp-1.21.0-dist \
  /nix/store/812p81phyz2gc0ph2w37ani7s4aibimn-python3.14-prefect-3.9.4-dist \
  /nix/store/zpyhf79kl47jazpgl8w4ny5q1zqzk9ba-python3.14-pydocket-0.31.0 \
  /nix/store/40g2x8lxaw2fxq6y9cndp3gf1bn7cb5w-python3.14-prefect-3.9.4-dist \
  /nix/store/dffnka9nv2bv62rypny1ygxjmb6491sb-mcp-nixos-3.0.2 \
  /nix/store/fv8y2nbif5n3zg0a2k8v6vz4xh10lkwx-python3.14-prefect-3.9.4 \
  /nix/store/f9m3ycxkibb31m81sks3hxqv2b4h7760-mcp-clickhouse-0.6.0-dist \
  /nix/store/bw29zmlxjvxxkmvahvcvsa10gdhall3l-python3.14-prefect-3.9.4 \
  /nix/store/6krr6a4471vzp20g0wxfg65bvqdrp8ql-powerview-2026.2.1 \
  /nix/store/2nha37wwkqr9dvccp5c4b7pyjnkj4wh1-python3.14-pydocket-0.31.0-dist \
  /nix/store/nbb0k1lww6v7v14vklhcyi5c3x87msvc-python3.13-prefect-3.9.4 \
  /nix/store/jxxvwwz9i28gnmanc7qfgpfvdr2c9znz-pdf-mcp-1.21.0 \
  /nix/store/whzj42j4gz87prwrmhqqn5pcg0vyiaai-mcp-clickhouse-0.6.0 \
  /nix/store/kv2slmcga8rnjlznaplyg2lzlij0sqyr-python3.13-pydocket-0.31.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 11 packages built:

- mcp-clickhouse
- mcp-nixos
- pdf-mcp
- powerview
- prefect
- hindsight-api-slim
- music-assistant
- python314Packages.prefect
- python314Packages.pydocket
- python313Packages.pydocket
- python313Packages.prefect

---
### `aarch64-linux`

  :white_check_mark: 11 packages built:

- mcp-clickhouse
- mcp-nixos
- pdf-mcp
- hindsight-api-slim
- powerview
- prefect
- python313Packages.pydocket
- python314Packages.prefect
- python314Packages.pydocket
- python313Packages.prefect
- music-assistant

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 10 packages built:

- hindsight-api-slim
- mcp-clickhouse
- mcp-nixos
- pdf-mcp
- powerview
- prefect
- python313Packages.prefect
- python313Packages.pydocket
- python314Packages.prefect
- python314Packages.pydocket

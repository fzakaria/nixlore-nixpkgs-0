From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nitypes: 1.1.0 -> 1.2.0.dev0
Date: Fri, 27 Nov 2026 10:34:01 +0000
Message-ID: <593966.c7216039955@nixpkgs.nixlore.dev>
In-Reply-To: <593966@nixpkgs.nixlore.dev>
References: <593966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593966#issuecomment-7216039955
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593966`
Commit: [`dbf6c92a01f3414bf4d340c02c00584223962343`](https://github.com/NixOS/nixpkgs/commit/dbf6c92a01f3414bf4d340c02c00584223962343) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dbf6c92a01f3414bf4d340c02c00584223962343..pull/593966/head))
Merge: [`a73245968207c462d1e4ab15fc1a4f702e84d280`](https://github.com/NixOS/nixpkgs/commit/a73245968207c462d1e4ab15fc1a4f702e84d280)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45981831001/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9mallci7aq8n5qw7izysrvq34f5vwwl3-python3.14-nidaqmx-1.7.0-dist \
  /nix/store/xcb2wip9swkdcyh4fk5rxmbh8gig780d-python3.14-nidaqmx-1.7.0 \
  /nix/store/1ff07b1n5fh9q54q0y63jrqhs4m1bh2w-python3.13-nidaqmx-1.7.0 \
  /nix/store/f6xvazpmj4wmrlxc311xg3a9lrgjklfc-python3.14-nitypes-1.2.0.dev0 \
  /nix/store/w961ma938fd6ijrmpf07mpg3fvbbk1c5-python3.13-nitypes-1.2.0.dev0 \
  /nix/store/lyvr639700bng02mpzhx7zhpdgaigk68-python3.13-nidaqmx-1.7.0-dist \
  /nix/store/qfg0r3bdngjivx7pkv9247d9y06bba3r-python3.14-nitypes-1.2.0.dev0-dist \
  /nix/store/wsalqa63gza0qklbw2pkj6bln0ipnf21-python3.13-nitypes-1.2.0.dev0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q2sz5wqwzw106x6isq1xdsx8nsg22qfx-python3.14-nitypes-1.2.0.dev0 \
  /nix/store/hfldyrwnxdvz9v4y14003ickp34a48fv-python3.14-nitypes-1.2.0.dev0-dist \
  /nix/store/34x919s7bq1y0a83dp6mfk21rpxn3il2-python3.13-nitypes-1.2.0.dev0-dist \
  /nix/store/4m6wkmjq15pyszcrayzjjgm9kgaahljq-python3.13-nidaqmx-1.7.0 \
  /nix/store/4bcfqm6yqkqzlw253f78s2p7xzim9lx8-python3.14-nidaqmx-1.7.0 \
  /nix/store/m2jnl8swg7zncsxl5fjk3khcq5aysppz-python3.13-nitypes-1.2.0.dev0 \
  /nix/store/ihqilanslm905k9cspb0ch25nwq6cdhc-python3.13-nidaqmx-1.7.0-dist \
  /nix/store/xr2z2bl0pd66g5qh1imi0xgia92fwk63-python3.14-nidaqmx-1.7.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/91bis4nv4l6959wcq7dji39j8kqdfvrn-python3.13-nidaqmx-1.7.0 \
  /nix/store/iqjv678p549azryr9h1pm5mvs1pksvny-python3.14-nidaqmx-1.7.0-dist \
  /nix/store/chwl4pbgvih9fga5nzs66zi9iandq1cd-python3.14-nitypes-1.2.0.dev0-dist \
  /nix/store/sdwqk7634wlvmfmjw8bn5vwrlrvgrldg-python3.14-nidaqmx-1.7.0 \
  /nix/store/nrm9ji2v3w2k4k23c77kfnqhn4ak5agd-python3.14-nitypes-1.2.0.dev0 \
  /nix/store/9j19gzjnx3c8qfmhakg4n4a19511ch8d-python3.13-nitypes-1.2.0.dev0 \
  /nix/store/x3j494zpp9w4x9qj429n5bl6hqxrvby4-python3.13-nidaqmx-1.7.0-dist \
  /nix/store/iicvlsvdsd3avadl0xi9hb935hgvz9vk-python3.13-nitypes-1.2.0.dev0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python314Packages.nidaqmx
- python314Packages.nitypes
- python313Packages.nitypes
- python313Packages.nidaqmx

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python314Packages.nidaqmx
- python314Packages.nitypes
- python313Packages.nitypes
- python313Packages.nidaqmx

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python313Packages.nidaqmx
- python313Packages.nitypes
- python314Packages.nidaqmx
- python314Packages.nitypes

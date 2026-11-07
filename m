From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.relay: 0.40.0 -> 0.61.0
Date: Sat, 07 Nov 2026 11:31:53 +0000
Message-ID: <562701.c6706285292@nixpkgs.nixlore.dev>
In-Reply-To: <562701@nixpkgs.nixlore.dev>
References: <562701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562701#issuecomment-6706285292
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 562701`
Commit: [`b1529dbfaf648b7bcfe0e96f5e96a0cc7ee084cf`](https://github.com/NixOS/nixpkgs/commit/b1529dbfaf648b7bcfe0e96f5e96a0cc7ee084cf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b1529dbfaf648b7bcfe0e96f5e96a0cc7ee084cf..pull/562701/head))
Merge: [`efd5b87b0d287449b6ee572b345b01ee047e6df4`](https://github.com/NixOS/nixpkgs/commit/efd5b87b0d287449b6ee572b345b01ee047e6df4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42367717496/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g16952pvxsr6vixbcimr4f146yipr9ir-relay-0.61.0 \
  /nix/store/di71vd0lzr8apzqszm2sa2bfz991328k-relay-0.61.0 \
  /nix/store/6pbj8qc53mgk1zd8hj1vh31pm9vz7lyg-relay-0.61.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5rsnlaxn882n7zc2z52hm12nn2kvjk36-relay-0.61.0 \
  /nix/store/i0wfcq21fn8ki6gkshk4jg4sjy2h21rm-relay-0.61.0 \
  /nix/store/7m5j271mywbaggmiry1p621k9ajilvk2-relay-0.61.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gnza8n9bmcfvmx3b0rnyzsxianafaljv-relay-0.61.0 \
  /nix/store/mqwp62fl5c9snpbgprbz4rlb5sjvf9xp-relay-0.61.0 \
  /nix/store/hca1q3lncz6zfbxi9y9lc61j02innl9r-relay-0.61.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- php83Extensions.relay
- php84Extensions.relay
- phpExtensions.relay (php85Extensions.relay)

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- php83Extensions.relay
- php84Extensions.relay
- phpExtensions.relay (php85Extensions.relay)

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- php83Extensions.relay
- php84Extensions.relay
- phpExtensions.relay (php85Extensions.relay)

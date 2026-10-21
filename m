From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.datastar-py: 1.0.2 -> 1.0.3
Date: Wed, 21 Oct 2026 23:11:10 +0000
Message-ID: <567543.c6328616984@nixpkgs.nixlore.dev>
In-Reply-To: <567543@nixpkgs.nixlore.dev>
References: <567543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567543#issuecomment-6328616984
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 567543`
Commit: [`cc80b9c5867678248db6de774dacdbd1e31309fe`](https://github.com/NixOS/nixpkgs/commit/cc80b9c5867678248db6de774dacdbd1e31309fe) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cc80b9c5867678248db6de774dacdbd1e31309fe..pull/567543/head))
Merge: [`836a40e859297de80f9069f0aefad8204357adf0`](https://github.com/NixOS/nixpkgs/commit/836a40e859297de80f9069f0aefad8204357adf0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39691020309/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x6cfryxyc6q5wqpwxfbpksj99k5pii6w-python3.14-datastar-py-1.0.3-dist \
  /nix/store/gz438gwvmzifbwnkpnqa0icwrsviahc5-spotdl-4.5.2 \
  /nix/store/jlq2wz4ijihl7fjcf2lh4gy7ahfs4f2j-python3.14-datastar-py-1.0.3 \
  /nix/store/vd0s4vzd1al4k34gaaagw4nkivgpclim-spotdl-4.5.2-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3z5b3k47aq7hfq1jjrd9092d6rnsxy36-python3.14-datastar-py-1.0.3-dist \
  /nix/store/9jmfxj9ancy7gf4wxnxxcnbk2k37h9ps-spotdl-4.5.2 \
  /nix/store/zvllv4q0hh8bz8vh6vw41xh76w4vz9ag-python3.13-datastar-py-1.0.3-dist \
  /nix/store/yxm8p61xalw056rdn7wavb7wkzxlnq9y-python3.14-datastar-py-1.0.3 \
  /nix/store/3f7qpgc1bi9fy8a1al23p4zv9sf4k99i-spotdl-4.5.2-dist \
  /nix/store/gkz0xicv4q3iwvf0skc227x26rj3lnsk-python3.13-datastar-py-1.0.3
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- python313Packages.datastar-py

  :white_check_mark: 2 packages built:

- python314Packages.datastar-py
- spotdl

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.datastar-py
- python314Packages.datastar-py
- spotdl

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- python313Packages.datastar-py
- python314Packages.datastar-py
- spotdl

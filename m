From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rucio: 41.5.1 -> 41.5.2
Date: Tue, 24 Nov 2026 06:00:29 +0000
Message-ID: <592254.c7123481816@nixpkgs.nixlore.dev>
In-Reply-To: <592254@nixpkgs.nixlore.dev>
References: <592254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592254#issuecomment-7123481816
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592254`
Commit: [`16f2289b0a6cd71526fa1e84ab5b4eae8bc97039`](https://github.com/NixOS/nixpkgs/commit/16f2289b0a6cd71526fa1e84ab5b4eae8bc97039) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/16f2289b0a6cd71526fa1e84ab5b4eae8bc97039..pull/592254/head))
Merge: [`cdf6b53c9222b12bcf4684ee18f4aa6e8578d96e`](https://github.com/NixOS/nixpkgs/commit/cdf6b53c9222b12bcf4684ee18f4aa6e8578d96e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45335212636/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g4dfgzspb5fv4nphp0hk40x2n6msw3yh-python3.13-rucio-41.5.2 \
  /nix/store/l8jsf9idamnq2g41fqanypqyc2zpzdqz-python3.13-rucio-41.5.2-dist \
  /nix/store/14hinzg4cd1533fa9iw4zbafdai0wk7w-python3.14-rucio-41.5.2-dist \
  /nix/store/lgv55z8fiph8s8gx1g2zbprqkg6bzg2r-python3.14-rucio-41.5.2-dist \
  /nix/store/asvmc508h3j6z6jlx9060pcmbmdiar08-python3.14-rucio-41.5.2 \
  /nix/store/n4zm2ffbmc3f8cgqm655k9d24svghppq-python3.14-rucio-41.5.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jjj730dmaip25xhfl72nxa4cgp4lm2b5-python3.14-rucio-41.5.2-dist \
  /nix/store/i7lvwy9b7yn8m4ngqxv4kwr5yb56gr2n-python3.13-rucio-41.5.2 \
  /nix/store/fg2b9im162zzr3p5rqv934s2spsz9yki-python3.14-rucio-41.5.2 \
  /nix/store/s34a3pzh83vkhcl9r7m226c5xxqpxq5i-python3.13-rucio-41.5.2-dist \
  /nix/store/7bpgwydm35frvn90w4dcz67lccx45fy0-python3.14-rucio-41.5.2 \
  /nix/store/4drps94mgk65j1gkzn307zqq1krixrm1-python3.14-rucio-41.5.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/diayj08ygfvk1whg49fwj1z84rz9mmzy-python3.14-rucio-41.5.2 \
  /nix/store/bj8x6bd5zgg2pdg7hlw7q7g6x2ckqj3q-python3.14-rucio-41.5.2 \
  /nix/store/lswhyzd833k4vxjdfm2wdy6svgrjdz7i-python3.14-rucio-41.5.2-dist \
  /nix/store/g1g2pfzglhkfzz0fsb24dj6xjfsrpg79-python3.14-rucio-41.5.2-dist \
  /nix/store/m73m8ghixlwhcppy65yjf49mpizg814b-python3.13-rucio-41.5.2-dist \
  /nix/store/l5i754ymaywwd6ls44hd4mq0znmg9dl5-python3.13-rucio-41.5.2
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- rucio
- python314Packages.rucio
- python313Packages.rucio

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.rucio
- rucio
- python314Packages.rucio

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- python313Packages.rucio
- python314Packages.rucio
- rucio

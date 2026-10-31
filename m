From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gammu: 1.44.1 -> 1.45.2
Date: Sat, 31 Oct 2026 05:29:46 +0000
Message-ID: <563930.c6539576062@nixpkgs.nixlore.dev>
In-Reply-To: <563930@nixpkgs.nixlore.dev>
References: <563930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563930#issuecomment-6539576062
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 563930`
Commit: [`3f556e444618d5e99828c737effe102bf17e0483`](https://github.com/NixOS/nixpkgs/commit/3f556e444618d5e99828c737effe102bf17e0483) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3f556e444618d5e99828c737effe102bf17e0483..pull/563930/head))
Merge: [`7b0d45bd276e8a1922c0c046cde4ae9031c1824f`](https://github.com/NixOS/nixpkgs/commit/7b0d45bd276e8a1922c0c046cde4ae9031c1824f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41172616618/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d146hbmk9d53z432rny0khg5833bspb1-python3.13-python-gammu-3.5.0 \
  /nix/store/dyzzjhfg1g2k2yhy37vrbl20m7m65ms8-gammu-1.45.1 \
  /nix/store/03xkh07ldizc9cy5c9615m7kyhizp3h9-python3.14-python-gammu-3.5.0-dist \
  /nix/store/xrmkjwzb0q9qyx7cs3di1spcj7lnc9a0-python3.13-python-gammu-3.5.0-dist \
  /nix/store/hvc37lnbixryjhhhdll3qi4ii1wpl5id-python3.14-python-gammu-3.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kc8r9gwg1p9x0zxqg11hkdmima4v0mkq-python3.14-python-gammu-3.5.0-dist \
  /nix/store/1vk2q410s0vrm5zaii2jb3xdaldb1qyd-python3.13-python-gammu-3.5.0-dist \
  /nix/store/y3kri73fx3v9hgd05mqnna94y2623xqj-python3.14-python-gammu-3.5.0 \
  /nix/store/r0yrzwhy4rvvrq71sqb29y7az76rqzhq-python3.13-python-gammu-3.5.0 \
  /nix/store/ilsqiw92i2shpi7h0cvm19bzx5mcas5x-gammu-1.45.1
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- gammu
- python314Packages.python-gammu
- python313Packages.python-gammu

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- gammu
- python314Packages.python-gammu
- python313Packages.python-gammu

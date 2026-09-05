From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3sup: modernize
Date: Sat, 05 Sep 2026 21:43:30 +0000
Message-ID: <555654.c5554983103@nixpkgs.nixlore.dev>
In-Reply-To: <555654@nixpkgs.nixlore.dev>
References: <555654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555654#issuecomment-5554983103
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`85fc054`](https://github.com/Defelo/nixpkgs-review-gha/commit/85fc0549658e31285fa30c00900130eb054e9e58))

Command: `nixpkgs-review pr 555654`
Commit: [`19d98e1658dd26938b9c210956e9d29ccca06527`](https://github.com/NixOS/nixpkgs/commit/19d98e1658dd26938b9c210956e9d29ccca06527) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/19d98e1658dd26938b9c210956e9d29ccca06527..pull/555654/head))
Merge: [``](https://github.com/NixOS/nixpkgs/commit/)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/33993674626/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/plhr4wj6mc8ff1sqmj155fkpdsk3pvn3-nuv-3.0.1-beta.2405292059 \
  /nix/store/j8slq7fn6rs5dvbfy2h54mfn7myzwglm-k3sup-0.13.12
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/yjfjz186scsvp629pz4kzplymzrp4bra-k3sup-0.13.12 \
  /nix/store/y7ks2jlqim8xcf35m2g8pyca43vm4hzg-nuv-3.0.1-beta.2405292059
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/mvkkg7h71ql3j18ysm2l1dq5f3l5z2k9-k3sup-0.13.12 \
  /nix/store/81c33qcdvzr9iv62vlahglbsahpkamdd-nuv-3.0.1-beta.2405292059
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- k3sup
- nuv

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- k3sup
- nuv

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- k3sup
- nuv

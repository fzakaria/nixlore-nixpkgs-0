From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.prboom: 0-unstable-2026-09-28 -> 0-unstable-2026-10-18
Date: Tue, 20 Oct 2026 17:33:30 +0000
Message-ID: <572529.c6297089487@nixpkgs.nixlore.dev>
In-Reply-To: <572529@nixpkgs.nixlore.dev>
References: <572529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572529#issuecomment-6297089487
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 572529`
Commit: [`8609d75740f47b96ee573cfcccf2df246d8ced3e`](https://github.com/NixOS/nixpkgs/commit/8609d75740f47b96ee573cfcccf2df246d8ced3e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8609d75740f47b96ee573cfcccf2df246d8ced3e..pull/572529/head))
Merge: [`f03eaf0d65801e59c415543cfcff854a1fac3b73`](https://github.com/NixOS/nixpkgs/commit/f03eaf0d65801e59c415543cfcff854a1fac3b73)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39458684284/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/avl9mjvmhy40b5yc6p5waw8i0lb0zv4d-retroarch-with-cores-1.22.2 \
  /nix/store/hkiw65j5if8v33n0pb7bkyk9v2s9dw5s-libretro-prboom-0-unstable-2026-10-05 \
  /nix/store/5md7j3sqg43ypfks5njsssmg4kph2lax-retroarch-with-cores-1.22.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8ssgvc8832iz545sq6qa8qwzhc4j7gwz-retroarch-with-cores-1.22.2 \
  /nix/store/fkdp7sgqr72ass4p0rq6pnxx5dspgjvj-retroarch-with-cores-1.22.2 \
  /nix/store/bp6pacg17shmv2m8sr9h3j1k4qymx6kc-libretro-prboom-0-unstable-2026-10-05
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- libretro.prboom
- retroarch-free
- retroarch-full

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- libretro.prboom
- retroarch-free
- retroarch-full

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*

From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limine: 9.5.1 -> 9.5.4
Date: Thu, 07 Aug 2025 15:34:20 +0000
Message-ID: <431757.c3164733996@nixpkgs.nixlore.dev>
In-Reply-To: <431757@nixpkgs.nixlore.dev>
References: <431757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431757#issuecomment-3164733996
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 431757`

Logs: https://github.com/jonhermansen/nixpkgs-review-gha/actions/runs/16808939091

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-431757-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/mfdxs0kfa2k7asg1g5fnrd3hxhnfj16b-limine-9.5.4 \
  /nix/store/9wqazslhrznfnk4smc0ac2fb0fy26ksp-limine-9.5.4-dev \
  /nix/store/g89jxxws1qrwa3nxzmbgr1gvd56x88wi-limine-9.5.4-doc \
  /nix/store/mxp960qjs9cg4xxz8ha35qskzwhjz1n6-limine-9.5.4-man
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-431757-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/y9v9kiry052ngnb3whqngpqwjhgd7gq2-limine-9.5.4 \
  /nix/store/g1plcbx61iw6n33wpi6s5b5q4wnlzpw2-limine-9.5.4-dev \
  /nix/store/f1c56yfy1in6qy2r6idnwdz0d3ywm8fk-limine-9.5.4-doc \
  /nix/store/jqxrcfn4gdm8qs4l5a7z908wcn646lxy-limine-9.5.4-man
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- limine
- limine.dev
- limine.doc
- limine.man

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- limine
- limine.dev
- limine.doc
- limine.man

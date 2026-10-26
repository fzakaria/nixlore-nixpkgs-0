From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neuropil: init at 1.0.2
Date: Mon, 26 Oct 2026 10:29:14 +0000
Message-ID: <544086.c6413809617@nixpkgs.nixlore.dev>
In-Reply-To: <544086@nixpkgs.nixlore.dev>
References: <544086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544086#issuecomment-6413809617
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 544086`
Commit: [`112fb140926fad0e6ed161ef51c70c54f58f9e52`](https://github.com/NixOS/nixpkgs/commit/112fb140926fad0e6ed161ef51c70c54f58f9e52) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/112fb140926fad0e6ed161ef51c70c54f58f9e52..pull/544086/head))
Merge: [`713c79cf546da84ff1cf3225631f31aff26a4060`](https://github.com/NixOS/nixpkgs/commit/713c79cf546da84ff1cf3225631f31aff26a4060)

Logs: https://github.com/imincik/nixpkgs-review-gha/actions/runs/40307149881/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/2vyjpc7h0s6q9ii34bh2acslzghzkdb4-qcbor-1.6.1 \
  /nix/store/905rba5gssjmw2gaqhnazi3pg1d2sm6n-msgpack-cmp-20
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/8znlrvnc5r1g3jy77d4fs17qnayz5qwh-msgpack-cmp-20 \
  /nix/store/igfzmaalr911jy3yv4ldyk173mwyvbc6-qcbor-1.6.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/d36r5vgllzw22pm8ssr6x63h7k4308n1-qcbor-1.6.1 \
  /nix/store/x7ng0c27m8wllvn0j7lv13vyhrap93qq-msgpack-cmp-20
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- neuropil

  :white_check_mark: 2 packages built:

- msgpack-cmp
- qcbor

---
### `aarch64-linux`

  :x: 1 package failed to build:

- neuropil

  :white_check_mark: 2 packages built:

- msgpack-cmp
- qcbor

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- neuropil

  :white_check_mark: 2 packages built:

- msgpack-cmp
- qcbor

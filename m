From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libck: modernize
Date: Fri, 04 Sep 2026 02:57:00 +0000
Message-ID: <559723.c5535013286@nixpkgs.nixlore.dev>
In-Reply-To: <559723@nixpkgs.nixlore.dev>
References: <559723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559723#issuecomment-5535013286
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`85fc054`](https://github.com/Defelo/nixpkgs-review-gha/commit/85fc0549658e31285fa30c00900130eb054e9e58))

Command: `nixpkgs-review pr 559723`
Commit: [`99fadae3f7225c11a7886b821d1625f5d0fb1cc3`](https://github.com/NixOS/nixpkgs/commit/99fadae3f7225c11a7886b821d1625f5d0fb1cc3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/99fadae3f7225c11a7886b821d1625f5d0fb1cc3..pull/559723/head))
Merge: [`4363fccfd10a16e7cb5f442ee4441181a7c2b56b`](https://github.com/NixOS/nixpkgs/commit/4363fccfd10a16e7cb5f442ee4441181a7c2b56b)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/33830921187/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/cxz9jr7bjh6a9wzs9cfarijyx62ziizn-relay-0.40.0 \
  /nix/store/6gjvv6jgbns9rsfpiv68957s06nb7krc-cyclone-0.36.0 \
  /nix/store/3d7fgrq6zfdzidkpfnhyzf34ch6xg3cl-relay-0.40.0 \
  /nix/store/232afmd0y2mvsliq6ws5683jdmyy9vmr-relay-0.40.0 \
  /nix/store/99iwriqdhr233s5q7a8z8r1d4v5my65h-ck-0.7.2 \
  /nix/store/0fa18bhjf5iadpvknvzxbdijbvs884kk-relay-0.40.0 \
  /nix/store/484rfyapwpgjm8bgfd0krccjxpkxl371-dnsperf-2.16.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/nmhhqnybi8igy9hrq0hbw8agr25n3dy8-ck-0.7.2 \
  /nix/store/8n4mqzyvmk6hd2sj7z8aq0s2f1aqr199-relay-0.40.0 \
  /nix/store/628fnr5vrywaja44jzd91pj03k0appps-relay-0.40.0 \
  /nix/store/3vgdrmc05wiyxx1fp8vfpzbqf4ahq3bp-relay-0.40.0 \
  /nix/store/pji325pfibswq42km56gg8kgbgv7rghq-dnsperf-2.16.0 \
  /nix/store/ck2lcr8f42fd0gha23nqpxkg3v105094-cyclone-0.36.0 \
  /nix/store/rji227xn3h1isyagiyh7ipphf5g3nlsi-relay-0.40.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/0z9z96m2cib8i6aps7sgihh7s3m8hz08-relay-0.40.0 \
  /nix/store/6mjy4r3c3xz689khyw60q3zdrcvrgp6m-relay-0.40.0 \
  /nix/store/ckikcz67ilmgdbf435xwsf2qnxgbal0y-ck-0.7.2 \
  /nix/store/dqifckggzwh0mi4srhnllxwdl5a051za-relay-0.40.0 \
  /nix/store/24zmwkhi60fjpbapdy2l22rr41x31k3c-relay-0.40.0
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- cyclone-scheme
- dnsperf
- libck
- php82Extensions.relay
- php83Extensions.relay
- phpExtensions.relay (php84Extensions.relay)
- php85Extensions.relay

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- cyclone-scheme
- dnsperf
- libck
- php82Extensions.relay
- php83Extensions.relay
- phpExtensions.relay (php84Extensions.relay)
- php85Extensions.relay

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- dnsperf

  :white_check_mark: 5 packages built:

- libck
- php82Extensions.relay
- php83Extensions.relay
- phpExtensions.relay (php84Extensions.relay)
- php85Extensions.relay

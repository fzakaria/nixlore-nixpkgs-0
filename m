From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminal-notifier: 2.0.0 -> 3.1.0
Date: Thu, 27 Aug 2026 22:29:11 +0000
Message-ID: <555789.c5445964172@nixpkgs.nixlore.dev>
In-Reply-To: <555789@nixpkgs.nixlore.dev>
References: <555789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555789#issuecomment-5445964172
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unifi-protect-backup doesn't build on latest unstable: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/33122238275/job/98691704964

## :x: `nixpkgs-review` result for [#555789](https://github.com/NixOS/nixpkgs/pull/555789)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`85fc054`](https://github.com/Defelo/nixpkgs-review-gha/commit/85fc0549658e31285fa30c00900130eb054e9e58))

Command: `nixpkgs-review pr 555789`
Commit: [`53c7346ca9aa1d72e042bde326610ef5cf221419`](https://github.com/NixOS/nixpkgs/commit/53c7346ca9aa1d72e042bde326610ef5cf221419) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/53c7346ca9aa1d72e042bde326610ef5cf221419..pull/555789/head))
Merge: [`510d18dab1ed0fbdda28eb64f9dd5c2b21838f89`](https://github.com/NixOS/nixpkgs/commit/510d18dab1ed0fbdda28eb64f9dd5c2b21838f89)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/33121657139/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/7w1yqjc16l7xk1q9sbmywg16nxrv1m9l-python3.13-apprise-1.13.0 \
  /nix/store/2nqcbqwi7lvxqyihq6x2w3lrvv5ycsvk-mealie-3.22.0-dist \
  /nix/store/39h3rblpiih0vjs3d9sc7zidqf3pz607-pinchflat-2025.9.26 \
  /nix/store/d0rlq1vj0bpza89q6v5skdarjin7ivm7-python3.13-pync-2.0.3 \
  /nix/store/v2a5k2jv4lff9mzk73cvbxffbnzs569x-terminal-notifier-3.0.0 \
  /nix/store/sx6rk4dg3qmhhq7l7kv7hadxk72vvzyh-profanity-0.18.2 \
  /nix/store/a9f94q8azc93qyxw4v8z7ydrlgh931c7-nixpkgs-manual-26.11 \
  /nix/store/34iz2vg1392zlq2lwkrm2rn488mk6xyh-borgmatic-2.1.7-dist \
  /nix/store/r48ym1ni73np92rcnsp7alinc6sqanjh-python3.14-apprise-1.13.0-dist \
  /nix/store/ri3d8ad304ma9b5vdiw8i0irz5i11y5c-python3.14-apprise-1.13.0 \
  /nix/store/ziz28mlbdir8vh3mclcxchd3max3sz55-shelfmark-1.3.11 \
  /nix/store/h2ngkv0mmixyd8nkdwsn226ld1j9lwqj-prometheus-borgmatic-exporter-0.5.0-dist \
  /nix/store/ibpbvrxqdv0miv8nrwgqyjrw42lf7dv0-python3.14-apprise-1.13.0 \
  /nix/store/qjsijac9spb6ic2q1rb943wg97pzb6a1-nemorosa-0.5.0-dist \
  /nix/store/lvbcvlgpd54lbvdlnda5jni2p1j2hr30-python3.13-prefect-3.8.4-dist \
  /nix/store/wfan7v1fh9bymvm8vi17q66w6qflv58v-python3.13-apprise-1.13.0-dist \
  /nix/store/ykmq71ihz66clmiahq99wbkir762p8bh-mealie-3.22.0 \
  /nix/store/3cbsflbkrvvlndcd29lhhxrxf8wmax8x-changedetection-io-0.53.6 \
  /nix/store/932yb35vsq6j7kplqyjdkj9pz8anf2s4-borgmatic-2.1.7 \
  /nix/store/dm1xpzii6v58ggn2c0ri9khskqqyl0x3-python3.14-prefect-3.8.4-dist \
  /nix/store/8rf5a5bcfg6nncli1bl6lb860gyhi2b6-python3.14-prefect-3.8.4-dist \
  /nix/store/f26k2b3k1y71m47z6zai47dcmal4pagl-python3.14-pync-2.0.3 \
  /nix/store/jhn0in0gb6xycm76lay6w7gycy2m8a83-python3.14-prefect-3.8.4 \
  /nix/store/h7w7fzvcf8pcv91d9rpwyip3cbr66inb-python3.14-apprise-1.13.0-dist \
  /nix/store/3d2jkaqbh27npdni3z5xipq3mh29ww9n-python3.14-prefect-3.8.4 \
  /nix/store/9hwlbffhkixr157f3afvagp5a5mwhwma-python3.14-pync-2.0.3-dist \
  /nix/store/sli632dnyaif9gxd918ngr6j6n2r8pdg-changedetection-io-0.53.6-dist \
  /nix/store/vv0c56dcijkg9lymjc24w6inh261c3bj-python3.13-pync-2.0.3-dist \
  /nix/store/m2p80n2kvnbjdaz1pzhswmn49434ll7j-moonraker-0.10.0 \
  /nix/store/g7y925qrl5029vv1kxmqrcfrz9j3j894-healthchecks-4.3 \
  /nix/store/arvlkc09xlyv9z5nfhv2riwy2lx7qfg8-python3.13-prefect-3.8.4 \
  /nix/store/65i6bsyaqan389khsiggl5kwd696kp0l-prometheus-borgmatic-exporter-0.5.0 \
  /nix/store/qg5phh1i0fprpgacxpw94xfbx0m4ndkf-nemorosa-0.5.0
```
---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- unifi-protect-backup

  :white_check_mark: 20 packages built:

- apprise
- borgmatic
- changedetection-io
- healthchecks
- mealie
- moonraker
- nemorosa
- nixpkgs-manual
- pinchflat
- prefect
- profanity
- prometheus-borgmatic-exporter
- python313Packages.apprise
- python313Packages.prefect
- python313Packages.pync
- python314Packages.apprise
- python314Packages.prefect
- python314Packages.pync
- shelfmark
- terminal-notifier

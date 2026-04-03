From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limine: 11.1.0 -> 11.2.1
Date: Fri, 03 Apr 2026 16:59:07 +0000
Message-ID: <506238.c4184268736@nixpkgs.nixlore.dev>
In-Reply-To: <506238@nixpkgs.nixlore.dev>
References: <506238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506238#issuecomment-4184268736
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 506238`
Commit: [`5aed82bd3f4da3efa6d381df6b41f221201b4fdf`](https://github.com/NixOS/nixpkgs/commit/5aed82bd3f4da3efa6d381df6b41f221201b4fdf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5aed82bd3f4da3efa6d381df6b41f221201b4fdf..pull/506238/head))
Merge: [`0393628a1764e58b3fde3b80d32b12f2009ceca1`](https://github.com/NixOS/nixpkgs/commit/0393628a1764e58b3fde3b80d32b12f2009ceca1)

Logs: https://github.com/jonhermansen/nixpkgs-review-gha/actions/runs/23954399817

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-506238-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:qr03m1ASykrCFP9VVzC6ZBzOvAU6IkuAYzMqsEky2jM=
  ' \
  /nix/store/3x9s2daahqqk2ayhl1i36rhwgy0619ym-limine-11.2.0 \
  /nix/store/k3ld1b1qbh9lssps9fh2b79gaxv90ia5-limine-11.2.0-dev \
  /nix/store/7xg6v1p5cxba05q804vzy8yyn8gyjssj-limine-11.2.0-doc \
  /nix/store/zvx0fz4qnpqlmhk66wnq4l7pkjbgdilx-limine-11.2.0-man \
  /nix/store/8l961jq29af61cbgz9waqy4fd27p2qnr-limine-11.2.0 \
  /nix/store/gvc46b0g5990w93ijwf0ipc7py0xdwa8-limine-11.2.0-dev \
  /nix/store/vhxrk7cmlahanzjwp0zgb785vsn3kqwq-limine-11.2.0-doc \
  /nix/store/ff6mghcvgm9jkqxq4ada22a63j3c742d-limine-11.2.0-man
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-506238-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:qr03m1ASykrCFP9VVzC6ZBzOvAU6IkuAYzMqsEky2jM=
  ' \
  /nix/store/lslyglil4h5l19pp245yagp9pvc81crj-limine-11.2.0 \
  /nix/store/s65s1dkq5044b8bvbq3pdrzc2657nkz2-limine-11.2.0 \
  /nix/store/ffla7sp1shwvk08dzs901b49fwkmjyy0-limine-11.2.0-dev \
  /nix/store/piw3h5y9w7n70a0gjjsx0ckk4bgmy7f3-limine-11.2.0-doc \
  /nix/store/7d212z8kg9rgcz2m0l43iyww8wjm99z4-limine-11.2.0-man \
  /nix/store/ks1jfm53s257pxw1qadn12v506dz6j1l-limine-11.2.0-dev \
  /nix/store/gi79hi92wjpdvq9djzn4vfbzaf736i35-limine-11.2.0-doc \
  /nix/store/mjlskjl8h4kc55r72bd560xlx7nfx4bw-limine-11.2.0-man
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- limine
- limine-full
- limine-full.dev
- limine-full.doc
- limine-full.man
- limine.dev
- limine.doc
- limine.man

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- limine
- limine-full
- limine-full.dev
- limine-full.doc
- limine-full.man
- limine.dev
- limine.doc
- limine.man

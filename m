From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] lutris-unwrapped: 0.5.22 -> 0.5.23
Date: Thu, 26 Nov 2026 19:06:00 +0000
Message-ID: <593706.c7201194338@nixpkgs.nixlore.dev>
In-Reply-To: <593706@nixpkgs.nixlore.dev>
References: <593706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593706#issuecomment-7201194338
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 593706`
Commit: [`b4f456191cac4cdba3a192a692545c2981cf9222`](https://github.com/NixOS/nixpkgs/commit/b4f456191cac4cdba3a192a692545c2981cf9222) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b4f456191cac4cdba3a192a692545c2981cf9222..pull/593706/head))
Merge: [`d53b66e25bda370c909b3bead0bc98f9b9f6b21f`](https://github.com/NixOS/nixpkgs/commit/d53b66e25bda370c909b3bead0bc98f9b9f6b21f)

Triggered by @VlaDexa (52157081)
Logs: https://github.com/VlaDexa/nixpkgs-review-gha/actions/runs/45860764833/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/ab1jn3y3nawilsn1aa3pzdnp8f7jmxpc-lutris-0.5.23 \
  /nix/store/awfzmsih3svs1q4bsz8pvmza91bq8fw2-lutris-unwrapped-0.5.23 \
  /nix/store/iwf5i12v1hnywshfqmjd7kfsdi9dj1mh-lutris-0.5.23
```
---
### `x86_64-linux`
:white_check_mark: 3 packages built:

- lutris-unwrapped
- lutris
- lutris-free

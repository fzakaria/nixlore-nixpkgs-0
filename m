From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-bin-unwrapped: 141.0.2 -> 141.0.3
Date: Thu, 07 Aug 2025 21:47:31 +0000
Message-ID: <431852.c3165886035@nixpkgs.nixlore.dev>
In-Reply-To: <431852@nixpkgs.nixlore.dev>
References: <431852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431852#issuecomment-3165886035
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 431852`

Logs: https://github.com/jonhermansen/nixpkgs-review-gha/actions/runs/16816479793

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-431852-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/6zir4vmsxbl1xi3wd60nggpk64jgj4xx-dropbox-cli-2024.04.17 \
  /nix/store/83gsm9qsil7cr7ljc7a2hhpn79czkhsp-dropbox-cli-2024.04.17-nautilusExtension \
  /nix/store/dkivh9gs30g5025bspdisxldx16nsrkq-dropbox-217.4.4417 \
  /nix/store/d7nyda915fi5xn68qglc9rarm3aaq2b3-caja-dropbox-1.28.0
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- dropbox
- dropbox-cli
- dropbox-cli.nautilusExtension
- mate.caja-dropbox

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*

From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] shogihome: 1.26.1 -> 1.27.0
Date: Fri, 20 Mar 2026 02:00:39 +0000
Message-ID: <501495.r3978922896@nixpkgs.nixlore.dev>
In-Reply-To: <501495@nixpkgs.nixlore.dev>
References: <501495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501495#pullrequestreview-3978922896
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Backporting this in consideration of the Electron EOL cycle, as noted in the comment: https://github.com/NixOS/nixpkgs/pull/501260#issuecomment-4094826356

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 501495`
Commit: `df4258f9bf72c7c27b5868d477595bb98891be5f`

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- shogihome

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- shogihome

---

electron-unwrapped-40.8.2 build for Linux is not yet done in Hydra.
```
> hydra-check electron_40 --channel=nixos-25.11 | head -5
Build Status for nixpkgs.electron_40.x86_64-linux on jobset nixos/release-25.11
https://hydra.nixos.org/job/nixos/release-25.11/nixpkgs.electron_40.x86_64-linux
✔  electron-40.6.1  2026-03-05  https://hydra.nixos.org/build/323143913
✔  electron-40.6.1  2026-03-02  https://hydra.nixos.org/build/323076737
✔  electron-40.3.0  2026-02-26  https://hydra.nixos.org/build/322978344
```

Reviewed-by: kachick <kachick@users.noreply.github.com>

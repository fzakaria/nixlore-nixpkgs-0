From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shogihome: unpin electron version
Date: Thu, 22 Oct 2026 09:12:21 +0000
Message-ID: <576803.c6337124984@nixpkgs.nixlore.dev>
In-Reply-To: <576803@nixpkgs.nixlore.dev>
References: <576803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576803#issuecomment-6337124984
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
> hydra-check electron --channel nixpkgs-unstable
Build Status for electron.x86_64-linux on jobset nixpkgs/unstable
https://hydra.nixos.org/job/nixpkgs/unstable/electron.x86_64-linux
✔                      electron-43.8.3   2026-10-22  https://hydra.nixos.org/build/350329661
✖ (Dependency failed)  electron-43.8.1   2026-10-21  https://hydra.nixos.org/build/350321392
✖ (Dependency failed)  electron-43.8.1   2026-10-21  https://hydra.nixos.org/build/350187748
✔                      electron-43.7.11  2026-10-19  https://hydra.nixos.org/build/345048780
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 576803`
Commit: `bf0793d5a1b88f23f10a37158d328ebc8cde6c21`

---
### `x86_64-linux`

  ✅ 1 package built:

- shogihome

---
### `aarch64-linux`

  ✅ 1 package built:

- shogihome

---
### `aarch64-darwin` (sandbox=false)

  ✅ 1 package built:

- shogihome

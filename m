From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] rumdl: disable checkPhase on Darwin
Date: Wed, 03 Dec 2025 15:13:44 +0000
Message-ID: <467504.r3535550249@nixpkgs.nixlore.dev>
In-Reply-To: <467504@nixpkgs.nixlore.dev>
References: <467504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467504#pullrequestreview-3535550249
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Hydra is stable right now, but I expect it will be flaky soon without this skip.
This is what we have seen in unstable channels and GHA.
```console
> hydra-check rumdl --arch aarch64-darwin --channel nixpkgs-25.11-darwin
Build Status for rumdl.aarch64-darwin on jobset nixpkgs/nixpkgs-25.11-darwin
https://hydra.nixos.org/job/nixpkgs/nixpkgs-25.11-darwin/rumdl.aarch64-darwin
✔  rumdl-0.0.185  2025-11-30  https://hydra.nixos.org/build/315274994
✔  rumdl-0.0.181  2025-11-25  https://hydra.nixos.org/build/315063307

> hydra-check rumdl --arch x86_64-darwin --channel nixpkgs-25.11-darwin
Build Status for rumdl.x86_64-darwin on jobset nixpkgs/nixpkgs-25.11-darwin
https://hydra.nixos.org/job/nixpkgs/nixpkgs-25.11-darwin/rumdl.x86_64-darwin
✔  rumdl-0.0.185  2025-11-30  https://hydra.nixos.org/build/315274991
✔  rumdl-0.0.181  2025-11-25  https://hydra.nixos.org/build/315063490
```
---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 467504`
Commit: `2dabcc33904fc15466f821622d8b66c4703805fa`

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- rumdl

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- rumdl

Reviewed-by: kachick <kachick@users.noreply.github.com>

From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-actions-lock: 0.2.0 -> 0.4.1
Date: Tue, 03 Nov 2026 10:45:00 +0000
Message-ID: <582608.r5750783329@nixpkgs.nixlore.dev>
In-Reply-To: <582608@nixpkgs.nixlore.dev>
References: <582608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582608#pullrequestreview-5750783329
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Compared with upstream assets
```bash
curl -OL https://github.com/github/gh-actions-lock/releases/download/v0.4.1/linux-amd64
chmod +x linux-amd64
```
```console
> git checkout 196b9268d4c3c357659a9450cfbf5a10a705e174
> linux-amd64 --no-fix --json | sha256sum
af3152c2cd9686dc11e962315b4982eddeaf6a4cd6a5c56de604dbd0e9ab858f  -
> /nix/store/37dibnap68kqcazmj4sk6sxrs347zvas-gh-actions-lock-0.4.1/bin/gh-actions-lock --no-fix --json | sha256sum
af3152c2cd9686dc11e962315b4982eddeaf6a4cd6a5c56de604dbd0e9ab858f  -
```
```console
> tree /nix/store/37dibnap68kqcazmj4sk6sxrs347zvas-gh-actions-lock-0.4.1/
/nix/store/37dibnap68kqcazmj4sk6sxrs347zvas-gh-actions-lock-0.4.1/
└── bin
    └── gh-actions-lock

2 directories, 1 file
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 582608`
Commit: `1a6898b9f094290a211cb547ecfe772fa0eb91c7`

---
### `x86_64-linux`

  ✅ 1 package built:

- gh-actions-lock

---
### `aarch64-linux`

  ✅ 1 package built:

- gh-actions-lock

---
### `aarch64-darwin` (sandbox=true)

  ✅ 1 package built:

- gh-actions-lock

---

[Built in this run](https://github.com/kachick/nixpkgs-reviewing-workspace/actions/runs/41620324819) (nixpkgs-review 4.0.0)

Reviewed-by: kachick <kachick@users.noreply.github.com>

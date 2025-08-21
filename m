From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmtime: 33.0.0 -> 36.0.2
Date: Thu, 21 Aug 2025 15:35:24 +0000
Message-ID: <435381.c3211129163@nixpkgs.nixlore.dev>
In-Reply-To: <435381@nixpkgs.nixlore.dev>
References: <435381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435381#issuecomment-3211129163
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 435381`
Commit: `a6f09af26b696edf37300ad743a39ef4f08f0e2a`

---
### `aarch64-darwin`

  :white_check_mark: 2 packages built:

- wasmtime
- wasmtime.dev

---

I also gave the C bindings a try against my #394870 branch, and it seems that the version bump has some breaking changes, my PR doesn't compile anymore. But AFAIK this would be the only package making use of the bindings, so that shouldn't be a blocker.

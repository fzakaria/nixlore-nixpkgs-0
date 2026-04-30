From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] OVMFFull: fix build on aarch64-darwin
Date: Thu, 30 Apr 2026 16:32:42 +0000
Message-ID: <513104.c4354291387@nixpkgs.nixlore.dev>
In-Reply-To: <513104@nixpkgs.nixlore.dev>
References: <513104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513104#issuecomment-4354291387
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Samba failed to build, which is why quickemu failed. Looks like that's typical for samba on aarch64-darwin, but maybe they could use a broken flag there.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 513104`
Commit: `85e0d4ddff0b8ef99b0c6291f626934e7ef0f3ce`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- quickemu

  :white_check_mark: 6 packages built:

- OVMF
- OVMF.fd
- OVMFFull
- OVMFFull.fd
- acpica-tools
- goldboot

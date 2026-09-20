From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oniux: 0.12.0 -> 0.13.0
Date: Sun, 20 Sep 2026 20:03:40 +0000
Message-ID: <564092.c5752312952@nixpkgs.nixlore.dev>
In-Reply-To: <564092@nixpkgs.nixlore.dev>
References: <564092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564092#issuecomment-5752312952
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works for me.
```
% ./results/oniux-x86_64-linux/bin/oniux curl -sSf https://check.torproject.org/api/ip | jq -e ".IsTor == true"
true
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 564092`
Commit: `f5e9bd4d2da768900b768cdf8137242ceaafed74`

---
### `x86_64-linux`

  ✅ 1 package built:

- oniux

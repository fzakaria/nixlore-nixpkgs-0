From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-heuristic-gc: 0.7.2 -> 0.7.3
Date: Mon, 23 Feb 2026 19:45:21 +0000
Message-ID: <492941.r3843159673@nixpkgs.nixlore.dev>
In-Reply-To: <492941@nixpkgs.nixlore.dev>
References: <492941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492941#pullrequestreview-3843159673
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I see a bunch of failures in `test_dominance.py`. I don't think I have the bandwidth to dig into this in the immediate future; @risicle can you see what's going on here?

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 492941`
Commit: `27f873ab79e313053d4605ac6f5e36164105ee76`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- nix-heuristic-gc
- nix-heuristic-gc.dist

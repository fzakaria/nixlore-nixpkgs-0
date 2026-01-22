From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] descent3-unwrapped: 1.5.0-beta-unstable-2025-06-15 -> 1.5.0-beta-unstable-2026-01-21
Date: Thu, 22 Jan 2026 14:38:25 +0000
Message-ID: <482200.r3692789985@nixpkgs.nixlore.dev>
In-Reply-To: <482200@nixpkgs.nixlore.dev>
References: <482200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482200#pullrequestreview-3692789985
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

@NixOS/nixpkgs-merge-bot merge

I tested this pull request on NixOS. Everything seemed to work fine.

## Reviewed points

- `nix-build -A descent3-unwrapped.tests` succeeds.
- I was able to start a single player game on the Pilot Training mission.
- I was able to beat Descent 3: Retribution level 4 in single player.
- I was able to start a multiplayer player game on the Frenzy (Monsterball) mission.
- The `descent3` package works fine.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 482200`
Commit: `c9b024b7abeed175b1278641e55cbb0c277919e9`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- descent3
- descent3-unwrapped

Reviewed-by: Jayman2000 <Jayman2000@users.noreply.github.com>

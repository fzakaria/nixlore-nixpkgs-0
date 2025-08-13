From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] rmfakecloud: 0.0.24 -> 0.0.25
Date: Wed, 13 Aug 2025 13:11:18 +0000
Message-ID: <433368.r3115961896@nixpkgs.nixlore.dev>
In-Reply-To: <433368@nixpkgs.nixlore.dev>
References: <433368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433368#pullrequestreview-3115961896
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks like ofborg is down, so that'd explain why passthru didn't work...

Ran nixosTests.rmfakecloud manually (passed) + nixpkgs-review for good measure.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 433368`
Commit: `4e534b5a24e5f6044487fd5b408976e62cdbee02`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rmfakecloud

Reviewed-by: martinetd <martinetd@users.noreply.github.com>

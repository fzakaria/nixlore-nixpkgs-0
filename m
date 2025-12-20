From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.11] nixosTests.syncthing-many-devices: fix
Date: Sat, 20 Dec 2025 03:14:49 +0000
Message-ID: <472467.r3600676648@nixpkgs.nixlore.dev>
In-Reply-To: <472467@nixpkgs.nixlore.dev>
References: <472467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472467#pullrequestreview-3600676648
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tested out this pull request. I can confirm that on the `release-25.11` branch, `nix-build -A nixosTests.syncthing-many-devices` fails and that this pull request fixes that failure.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 472467`
Commit: `c9eabb5e68a782f3da6a1c2abce792548367b9eb`

Reviewed-by: Jayman2000 <Jayman2000@users.noreply.github.com>

From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos: allow core modules to be evaluated more independently.
Date: Wed, 08 Apr 2026 14:02:14 +0000
Message-ID: <507676.c4206824020@nixpkgs.nixlore.dev>
In-Reply-To: <507676@nixpkgs.nixlore.dev>
References: <507676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507676#issuecomment-4206824020
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's error prone and there's also quite a bit of arbitrariness, like here, for example:
> if networking.enableIPv6 is not defined can you really just assume IPv6 is configured?

There's nothing arbitrary about this: It's simply the options default. So what we are effectively saying in this PR is:  An "unset enableIPv6 option is the same as an undefined enableIPv6 option". Nothing more. That's true for all of them.

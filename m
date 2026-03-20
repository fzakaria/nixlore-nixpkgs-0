From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [Backport release-25.11] jackett: 0.22.2390 -> 0.24.1066
Date: Fri, 20 Mar 2026 04:23:21 +0000
Message-ID: <478956.c4095431138@nixpkgs.nixlore.dev>
In-Reply-To: <478956@nixpkgs.nixlore.dev>
References: <478956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478956#issuecomment-4095431138
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have already posted a nixpkgs review of the nixos tests above. (In this case they aren't that useful https://github.com/NixOS/nixpkgs/blob/c45258cc410eb1f302f8d94c12ca65c1569d0a6b/nixos/tests/jackett.nix#L21)

And from the acceptable backport section

> Services that would fail without up-to-date client software

This category fits perfectly for Jackett. See the amount of domain changes they make, fixing issues daily https://github.com/jackett/jackett/commits eg. https://github.com/Jackett/Jackett/commit/674ebf7c014aaf8b20b8223815cde7c1258b72c0

We also could have kept this PR open, I don't close other people's issues and PRs this easily when it's clear there's some discussion left to be had.

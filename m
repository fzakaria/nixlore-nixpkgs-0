From: "ngkz" <ngkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] nixos/btrfs: use algorithm names instead of kernel module names
Date: Mon, 09 Feb 2026 22:13:15 +0000
Message-ID: <473647.c3874146650@nixpkgs.nixlore.dev>
In-Reply-To: <473647@nixpkgs.nixlore.dev>
References: <473647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473647#issuecomment-3874146650
X-GitHub-Login: ngkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dramforever could you merge this? nixos-25.11-small update today breaks my system because it updates kernel to 6.19 and  kernel 6.19 doesn't have blake2b_generic module.

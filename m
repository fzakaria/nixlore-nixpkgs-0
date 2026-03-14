From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "nixos-rebuild-ng: use remote journalctl instead of pipe for logs"
Date: Sat, 14 Mar 2026 22:55:44 +0000
Message-ID: <499837.r3949392040@nixpkgs.nixlore.dev>
In-Reply-To: <499837@nixpkgs.nixlore.dev>
References: <499837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499837#pullrequestreview-3949392040
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, since this caused regressions in common use cases.

We can then come up with a solution for the stdio disconnects that doesn't cause regressions as a follow up.

From: "PRESFIL" <PRESFIL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] throne: 1.0.8-unstable-2025-10-29 -> 1.0.13
Date: Mon, 26 Jan 2026 18:30:13 +0000
Message-ID: <475843.c3801083746@nixpkgs.nixlore.dev>
In-Reply-To: <475843@nixpkgs.nixlore.dev>
References: <475843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475843#issuecomment-3801083746
X-GitHub-Login: PRESFIL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current commit is working.

It is worth noting that `~/.config/Throne/` has to be deleted due to the fact
that the version was initially downloaded from main, and then we switched to the
`xhttp` branch. I already did this, but within a month I had forgotten.

Apparently on main there is now a version with a modified `xray-core` config
format that is incompatible with the `xhttp` branch (true 1.0.13). But when
updating to 1.0.13, `nixpkgs` users will not need to do this.

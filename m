From: "M0NsTeRRR" <M0NsTeRRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] overseerr: migrate overseerr to seerr
Date: Sun, 02 Nov 2025 17:51:27 +0000
Message-ID: <450096.c3478143540@nixpkgs.nixlore.dev>
In-Reply-To: <450096@nixpkgs.nixlore.dev>
References: <450096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450096#issuecomment-3478143540
X-GitHub-Login: M0NsTeRRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> you'd also need to change [release notes](https://github.com/NixOS/nixpkgs/blob/7170fcb13c15b4eb078705185a2c076ccbb165b5/nixos/doc/manual/release-notes/rl-2511.section.md?plain=1#L31) for 25.11 as overseerr was just merged into unstable this release I think. Dunno how the project handles aliases when the option hadn't hit stable, but I guess it being there can't hurt.

Hmm, this PR won’t be merged before NixOS 25.11 anyway, so nothing needs to be changed for now, right? Since we’re waiting for the first Seerr release.

> Is there anything missing on these PR's? Or is it just waiting for the seerr release?

Just waiting for seerr release and merge the other PR first

> nit: maintainer change should probably be a separate commit, seeing maintainers-list history, i.e "maintainers: drop {name}"

Will do it thanks :)

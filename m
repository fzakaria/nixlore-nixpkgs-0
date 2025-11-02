From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] overseerr: migrate overseerr to seerr
Date: Sun, 02 Nov 2025 14:59:57 +0000
Message-ID: <450096.c3478026064@nixpkgs.nixlore.dev>
In-Reply-To: <450096@nixpkgs.nixlore.dev>
References: <450096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450096#issuecomment-3478026064
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you'd also need to change [release notes](https://github.com/NixOS/nixpkgs/blob/7170fcb13c15b4eb078705185a2c076ccbb165b5/nixos/doc/manual/release-notes/rl-2511.section.md?plain=1#L31) for 25.11 as overseerr was just merged into unstable this release I think. 
Dunno how the project handles aliases when the option hadn't hit stable, but I guess it being there can't hurt.

Is there anything missing on these PR's? Or is it just waiting for the seerr release?

nit: maintainer change should probably be a separate commit, seeing maintainers-list history, i.e "maintainers: drop {name}"

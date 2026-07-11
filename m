From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {cryfs,vaults}: drop due to fuse dependency
Date: Sat, 11 Jul 2026 22:12:08 +0000
Message-ID: <540864.c4948942205@nixpkgs.nixlore.dev>
In-Reply-To: <540864@nixpkgs.nixlore.dev>
References: <540864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540864#issuecomment-4948942205
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Aleksanaa, @benneti: I was unable to separate `cryfs` from `vaults`, as unlike `plasma-vault`, `vaults` seems to always expect it inside the Flatpak environment. Please let me know if I've overlooked something and there's a way to keep `vaults` in-tree.

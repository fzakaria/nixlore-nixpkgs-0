From: "viluon" <viluon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: 2025.3 -> 2026.1.1
Date: Tue, 07 Apr 2026 07:47:59 +0000
Message-ID: <506422.c4197371965@nixpkgs.nixlore.dev>
In-Reply-To: <506422@nixpkgs.nixlore.dev>
References: <506422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506422#issuecomment-4197371965
X-GitHub-Login: viluon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@theCapypara yes, I [already do this](https://github.com/viluon/nixos/blob/59457016d6fb90d21645fd8ea6cba069a8418da7/flake.nix#L14-L15) with flakes and I use unstable packages in some places. In fact, [I use IntelliJ IDEA from unstable](https://github.com/viluon/nixos/blob/59457016d6fb90d21645fd8ea6cba069a8418da7/modules/editors/idea.nix).

Btw I only recently checked the release cadence of VS Code on stable NixOS -- apparently it also sticks to a major & minor version for a given stable release. If the desired approach for stable NixOS is no minor upgrades of JetBrains software, that would align with what's done for VS Code. So, my expectations of more frequent updates of JetBrains on stable seem to be misguided. As it so happened, many previous minor upgrades made it to stable NixOS for whatever reason, but it seems that expecting the latest release to land in stable, even though it brings no (meaningful) breaking changes, is a mistake.

With that, I no longer think it's a good idea to merge this PR.

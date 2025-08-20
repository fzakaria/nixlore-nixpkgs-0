From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: recycle-bin.yazi
Date: Wed, 20 Aug 2025 00:20:52 +0000
Message-ID: <435128.c3203383947@nixpkgs.nixlore.dev>
In-Reply-To: <435128@nixpkgs.nixlore.dev>
References: <435128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435128#issuecomment-3203383947
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is likely because Nixpkgs is no longer using package requests to coordinate new package additions.

This change has the benefit of decreasing future maintainer burden on the long term, and was implemented after several contributors reached a consensus. You can read more about this on Pull Request [#391926](https://www.github.com/NixOS/nixpkgs/pull/391926) and Issue [#425040](https://www.github.com/NixOS/nixpkgs/issues/425040).

That said, we encourage you to [contribute](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package) this package as a Pull Request yourself - should you need any help during packaging, feel free to reach out on [Matrix](https://matrix.to/#/#dev:nixos.org) or [Discourse](https://discourse.nixos.org/c/dev/14).

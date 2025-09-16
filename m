From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zapret: mention that `blockcheck` requires `nftables` or `iptables`
Date: Tue, 16 Sep 2025 14:39:09 +0000
Message-ID: <442016.c3299084638@nixpkgs.nixlore.dev>
In-Reply-To: <442016@nixpkgs.nixlore.dev>
References: <442016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442016#issuecomment-3299084638
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> you don't need a second -p arg

Removed it.

> btw, why making separate PRs about the same module, if you could make a single PR with multiple commits in it?

They are logically unrelated changes, both of which ended up requiring some tweaking and could have raised objections, so I don't think there's a good reason to make them depend on each other.

> Speaking of modules: since you're editing a module and not a package, the title prefix (in both commit and PR) should be `nixos/PROGRAMNAME`. Same applies to the rest of your Zapret-related PRs (I've only found one prior to commenting here)

Fixed, thank you.

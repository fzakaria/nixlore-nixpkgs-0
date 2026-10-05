From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.05] navidrome: 0.64.0 -> 0.64.2
Date: Mon, 05 Oct 2026 18:40:13 +0000
Message-ID: <568395.c6000788162@nixpkgs.nixlore.dev>
In-Reply-To: <568395@nixpkgs.nixlore.dev>
References: <568395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568395#issuecomment-6000788162
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@staticdev do you think we should skip this test and file a bug upstream? or do you suspect something in nix?

--
I've [started a chat](https://discord.com/channels/671335427726114836/704303730660737113/1556739227952226455) in the #dev channel for navidrome's discord

-- edit 2

This looks like our problem https://github.com/navidrome/navidrome/pull/6221

-- edit 3

I've 5x run `nix build .#navidrome --rebuild` and not gotten the panic once. @staticdev since you can repro do you want to try that PR as a patch?

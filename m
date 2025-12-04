From: "LuckShiba" <LuckShiba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/niri: add nautilus to systemPackages"
Date: Thu, 04 Dec 2025 08:55:50 +0000
Message-ID: <467223.c3610954155@nixpkgs.nixlore.dev>
In-Reply-To: <467223@nixpkgs.nixlore.dev>
References: <467223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467223#issuecomment-3610954155
X-GitHub-Login: LuckShiba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I personally think it should be enabled by default, as part of being a requirement of niri, by default, for something as basic as the file picker portal to work. For solving the problem of polluting the environment with Nautilus, I'm in favor of #467769 instead, it's the best of the two worlds. No Nautilus in environment, no broken portal.

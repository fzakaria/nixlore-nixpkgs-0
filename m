From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/63] COSMIC Beta
Date: Mon, 08 Sep 2025 12:18:03 +0000
Message-ID: <440950.c3266025100@nixpkgs.nixlore.dev>
In-Reply-To: <440950@nixpkgs.nixlore.dev>
References: <440950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440950#issuecomment-3266025100
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @HeitorAugustoLN does `cosmic-initial-setup` autostart on its own or do we need to wrap it with `pkgs.makeAutostartItem` in the NixOS module?

The autostart item is already included in the `installPhase`

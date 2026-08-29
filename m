From: "llyama" <llyama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.resolved: incorrectly generates the configuration file
Date: Sat, 29 Aug 2026 00:08:16 +0000
Message-ID: <480964.c5459050833@nixpkgs.nixlore.dev>
In-Reply-To: <480964@nixpkgs.nixlore.dev>
References: <480964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480964#issuecomment-5459050833
X-GitHub-Login: llyama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I remain on stable 26.05 but happened to notice the `FallbackDNS=` options were populated with defaults again on my system. It looks like #546801 makes `null` now not work and reverts to the previous behaviour of needing to set it to an empty list.

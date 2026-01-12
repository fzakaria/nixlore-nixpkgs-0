From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/ensure-printers: service fails during boot when host machine relies on wireless connectivity
Date: Mon, 12 Jan 2026 20:52:05 +0000
Message-ID: <478174.c3740439207@nixpkgs.nixlore.dev>
In-Reply-To: <478174@nixpkgs.nixlore.dev>
References: <478174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478174#issuecomment-3740439207
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No need to apologise.

> but I'm still confused as to why you think that the aforementioned solution (network-online.target) isn't a viable solution.

Because ideally you don't need network access to just configure your printers. Also, there is no guarantee that when the network comes online (this already isn't super well-defined, see https://systemd.io/NETWORK_ONLINE) CUPS will be able to connect to the printer (it may be off, or you're connected to a different network).

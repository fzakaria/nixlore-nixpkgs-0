From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd/networkd: explicitly include networkd config in /etc
Date: Thu, 19 Nov 2026 21:23:58 +0000
Message-ID: <588236.c7022613616@nixpkgs.nixlore.dev>
In-Reply-To: <588236@nixpkgs.nixlore.dev>
References: <588236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588236#issuecomment-7022613616
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thinking about this more, I'm wondering if the issue here is not bigger than only networkd? Aren't we missing all default config files that systemd usually finds under /usr/lib?
Things like nvpcr, ntp-units.d, repart, etc?

Not sure if that means that we should put all of those in /etc then, or if for some reason those don't matter for us?

The more I think about it, the less sure I am that it's actually a good idea to remove this patch, especially given that it's a very small patch.

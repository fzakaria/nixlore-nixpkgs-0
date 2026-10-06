From: "ferris-qq" <ferris-qq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: warn when both `services.dnsmasq` and `cfg.dns` are set
Date: Tue, 06 Oct 2026 08:32:20 +0000
Message-ID: <560221.r5425785755@nixpkgs.nixlore.dev>
In-Reply-To: <560221@nixpkgs.nixlore.dev>
References: <560221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560221#pullrequestreview-5425785755
X-GitHub-Login: ferris-qq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for adding the trailer!

1a3473cd2d has the same tree as 374f9c761a, and the eval from my last comment gives the same results on it: `services.dnsmasq` with its defaults next to `dns = "dnsmasq"` gets the warning, while the DHCP-only config and `checkForDnsmasq = false` get none.

The CI failure is unrelated to the change: the three cancelled jobs, the x86_64-linux build among them, were never picked up by a runner ("The job was not acquired by Runner of type hosted even after multiple attempts").

Disclosure: tested and drafted with help from Claude Code (Claude Opus 5.5).

Reviewed-by: ferris-qq <ferris-qq@users.noreply.github.com>

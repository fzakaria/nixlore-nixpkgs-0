From: "novalkun" <novalkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: 5.4.0 -> 5.4.1
Date: Tue, 20 Oct 2026 11:46:10 +0000
Message-ID: <576356.r5584542984@nixpkgs.nixlore.dev>
In-Reply-To: <576356@nixpkgs.nixlore.dev>
References: <576356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576356#pullrequestreview-5584542984
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on NixOS with systemd-resolved: builds fine, `go test ./daemon/dns/` passes, and connect works with DNS via NordDNS (DNSSEC=no on nordlynx as per upstream change).

Reviewed-by: novalkun <novalkun@users.noreply.github.com>

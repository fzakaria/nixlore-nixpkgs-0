From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nftables: enable by default
Date: Mon, 23 Mar 2026 18:15:41 +0000
Message-ID: <477049.c4112739613@nixpkgs.nixlore.dev>
In-Reply-To: <477049@nixpkgs.nixlore.dev>
References: <477049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477049#issuecomment-4112739613
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests passed. Might still be a good idea to wait with a merge after 26.05 is released to have a full release-cycle in unstable to see how it goes. There's no real hurry afaik?


Maybe it'd be nice to warn if backend != iptables and networking.firewall.extra(Stop)Commands is set to prevent custom rules to just silently vanish with the changed default.

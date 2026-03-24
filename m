From: "Elec3137" <Elec3137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nftables: enable by default
Date: Tue, 24 Mar 2026 02:27:40 +0000
Message-ID: <477049.c4114949395@nixpkgs.nixlore.dev>
In-Reply-To: <477049@nixpkgs.nixlore.dev>
References: <477049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477049#issuecomment-4114949395
X-GitHub-Login: Elec3137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's no real hurry afaik?

Well, I believe `waydroid` is still broken by default (linked issue).
I wouldn't want to rush this change just because of it, of course; I would prefer a patch specifically for it for the time being, which is what https://github.com/NixOS/nixpkgs/pull/466473 was intended to be.

> Maybe it'd be nice to warn if backend != iptables and networking.firewall.extra(Stop)Commands is set to prevent custom rules to just silently vanish with the changed default.

Sounds like a good idea; I don't know the intricacies of the nixos firewall system, but I might learn ✨

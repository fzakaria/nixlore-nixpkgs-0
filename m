From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: fix terminal corruption from background journalctl
Date: Sat, 14 Mar 2026 17:12:21 +0000
Message-ID: <498801.c4060909088@nixpkgs.nixlore.dev>
In-Reply-To: <498801@nixpkgs.nixlore.dev>
References: <498801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498801#issuecomment-4060909088
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems tricky to me to prioritize an issue that is inconvenient but does not make a machine unusable, over a fix for an issue that can actually leave remote machines in a broken/unreachable state. But I'll defer to your judgement as maintainer.

This is not really how it works. I assume people that are affect for this remote activation issue already have workarounds, vs breaking people current setups.

Sadly for something that is so used like `nixos-rebuild`, the second case needs to be fixed ASAP, while the first one we can take a further look.

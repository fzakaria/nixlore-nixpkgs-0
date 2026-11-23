From: "mjm" <mjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nut: fix systemd units to more closely match upstream units
Date: Mon, 23 Nov 2026 17:41:05 +0000
Message-ID: <530197.c7109023943@nixpkgs.nixlore.dev>
In-Reply-To: <530197@nixpkgs.nixlore.dev>
References: <530197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530197#issuecomment-7109023943
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm wondering why you don't just use the actual upstream unit files then and do the nixos-specific fixups using a dropin? That's a fairly common approach in nixpkgs.

I'm aware, but I wasn't trying to change the fundamental approach taken here for the module. I only fixed the units included in the package to be able to see what they are intended to look like. It could maybe be a future change to update the module to use these + drop-ins.

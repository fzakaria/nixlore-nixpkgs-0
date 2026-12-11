From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/modular-services: split system-specific config out of `pkgs.<pkg>.services.<service>`
Date: Fri, 11 Dec 2026 10:02:49 +0000
Message-ID: <540863.c7616833132@nixpkgs.nixlore.dev>
In-Reply-To: <540863@nixpkgs.nixlore.dev>
References: <540863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540863#issuecomment-7616833132
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eveeifyeve:

> The issues I see with this pr is context switching and sync issues across the ecosystems. Because lets say a modular service was created in a pr and wants let's say set's an option for systemd and finit, how would you do that without upstream that section first? I have to now I have create a pr in finix, merge it first then merge the upstream pr.

there may be legitimate environment-specific configuration options, but i think the likes of #577887 / #583340 may go some way toward tackling this.

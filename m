From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: migrate nixosTests to systemd-nspawn where appropriate
Date: Sun, 23 Aug 2026 21:16:30 +0000
Message-ID: <555640.c5388508409@nixpkgs.nixlore.dev>
In-Reply-To: <555640@nixpkgs.nixlore.dev>
References: <555640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/555640#issuecomment-5388508409
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think switch tests to nspawn is a horrendous idea, as it doesn't test any of the systemd hardening stuff, which do run on every NixOS host, so essentially you're testing something else than what is being ran on actual NixOS hosts. Also in order for one to build nspawn tests they have to use some fucked experimental system features that are poorly documented and have no roadmap for stabilization, might as well require flakes too (LOL).

Sure. These are all good points. That is why I put "where appropriate". For mission critical things, yes, I agree, it probably doesn't belong and the conversion is inappropriate. But for the random services that aren't testing much anyways, I see no reason not to?

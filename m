From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams/gaming: init
Date: Tue, 22 Sep 2026 07:41:37 +0000
Message-ID: <565441.c5772885391@nixpkgs.nixlore.dev>
In-Reply-To: <565441@nixpkgs.nixlore.dev>
References: <565441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565441#issuecomment-5772885391
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Invites sent! Happy to see so much interest!

@YellowOnion, I wasn't able to invite you because GitHub says you aren't part of the organization. Are you not currently a NixOS org member?

> Slight clarification though, I assume this would be for game-related packages (launchers, companion apps), not just games themselves?

Exactly, @DrymarchonShaun. While there are already specialized teams (like the `steam` team), the idea behind this one is to cover the broader NixOS gaming ecosystem. Team description (pending changes): `Maintain games, game engines, launchers, compatibility layers, game-related utilities and other gaming software in nixpkgs.`

Older games are just one example of packages that often become unmaintained and lose visibility. Another good example is `heroic`: it had a solo maintainer for a long time, and I took over after they retired. However, it's a package that requires frequent small fixes and dependency updates (looking at you, Electron!). Thankfully, `heroic` currently has more maintainers sharing the load, but a dedicated team like this can really improve the reliability of game-related packages across the NixOS ecosystem and help review new gaming related packages.

I'm currently going through older, unmaintained games in Nixpkgs to modernize them and expand platform support. One recent example:

- https://github.com/NixOS/nixpkgs/pull/565409

I know everyone will have their own specific gaming interests, so there's absolutely no pressure to work on things outside your wheelhouse. Just expect the team handle to get pinged for a wide variety of gaming-related packages!

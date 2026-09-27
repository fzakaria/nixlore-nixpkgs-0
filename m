From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treefmt.withConfig: use `runCommand` in place of `runCommandLocal` in `check` drv
Date: Sun, 27 Sep 2026 08:13:02 +0000
Message-ID: <567337.r5329459464@nixpkgs.nixlore.dev>
In-Reply-To: <567337@nixpkgs.nixlore.dev>
References: <567337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567337#pullrequestreview-5329459464
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Initial thoughts. I'm unconvinced we _don't_ want `local` here, as this feels like the normal use-case for it.

It'd also be nice for the two/three changes to be two/three commits, as they seem like distinct logical units.

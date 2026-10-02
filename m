From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] victorialogs: 1.52.0 -> 1.53.0
Date: Fri, 02 Oct 2026 16:11:01 +0000
Message-ID: <569153.c5956384707@nixpkgs.nixlore.dev>
In-Reply-To: <569153@nixpkgs.nixlore.dev>
References: <569153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569153#issuecomment-5956384707
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Means we want to stay on a matching LTS for a release in the future? Fine for me, we consider then apply the same for*- logs and *-traces

We could still pull 26.05 forward to 1.53.0, but right now stable is on the LTS. According to their release notes, LTS are good for a year, which may kinda meh given our own release schedule as a normal practice. Unless we want to support both LTS and non-LTS, but that's a much bigger decision to make.

https://docs.victoriametrics.com/victorialogs/lts-releases/ - LTS is 1.52.x, which we're now past on unstable.
https://docs.victoriametrics.com/victoriametrics/lts-releases/ - LTS is 1.48.x, which we're well past on both channels.

victoriatraces hasn't even reached 1.0 yet and doesn't seem to offer an LTS.

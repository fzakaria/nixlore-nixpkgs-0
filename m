From: "kivikakk" <kivikakk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMix: add support for removing target config
Date: Fri, 01 Aug 2025 03:15:20 +0000
Message-ID: <429770.c3142024751@nixpkgs.nixlore.dev>
In-Reply-To: <429770@nixpkgs.nixlore.dev>
References: <429770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429770#issuecomment-3142024751
X-GitHub-Login: kivikakk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adamcstephens You have no idea how many hacks I just got to remove from my projects 😭 deps_nix is amazing! I was thinking I'd have to build something like this for quite a while now — the automatic Rustler workarounds, GitHub and git dependency fetches in particular are such a delight.

Thank you! I think we can close this out — when I get a little time, I'll come back with a PR for the manual. Only mix2nix and FOD with `fetchMixDeps` get a mention at the moment, and this so badly needs to be better surfaced! 🤍

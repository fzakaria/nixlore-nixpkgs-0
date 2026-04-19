From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prettier: 3.6.2 -. 3.8.1
Date: Sun, 19 Apr 2026 15:27:46 +0000
Message-ID: <490347.c4276217755@nixpkgs.nixlore.dev>
In-Reply-To: <490347@nixpkgs.nixlore.dev>
References: <490347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490347#issuecomment-4276217755
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fantastic, thank you! Do you want to submit this as a separate PR, or should I incorporate this in the current PR?

Welcome as always!

I've pushed cleaned-up changes to [`S0AndS0/nixpkgs:prettier-upgrade`](https://github.com/S0AndS0/nixpkgs/tree/prettier-upgrade), and I'd be totally okay if ya wanted to fetch and squash 'em into this PR with some sorta _"co-authored"_ note in the message

Warning; to confirm things really work with plugins, I had to adjust `pluginDir` to make it work on my system...  there currently be nine Prettier plugins I wanna submit PR(s) for x-]

**Edit** oh, and one thing that's bothering me from yesterday's exploration is `./missing-hashes.json` does list the oxc WASM package as a dependency.  I've not checked yet, but have a feeling we might be able to `cp` it from `node_modules`, along with any of its dependencies, instead of manually re-packaging via Nix code

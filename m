From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] monotone, fetchmtn: drop
Date: Sat, 25 Jul 2026 16:48:13 +0000
Message-ID: <545610.r4779662229@nixpkgs.nixlore.dev>
In-Reply-To: <545610@nixpkgs.nixlore.dev>
References: <545610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545610#pullrequestreview-4779662229
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

this at the very least needs `pkgs/top-level/aliases.nix` entries for `monotone` and `fetchmtn`. I'd also prefer this being split into three commits:
- `ikiwiki: remove monotone support`
- `fetchmtn: drop`
- `monotone: drop`

The fetcher throw can just be a regular throw as any. The evaluator will not attempt to use the throw as a function, because it exits before that.

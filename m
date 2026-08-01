From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.markdown: loosen lua dependency to allow 5.4
Date: Sat, 01 Aug 2026 09:58:25 +0000
Message-ID: <547964.r4834433060@nixpkgs.nixlore.dev>
In-Reply-To: <547964@nixpkgs.nixlore.dev>
References: <547964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547964#pullrequestreview-4834433060
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The markdown package hasn't been updated in 11 years.
And apparently [it's broken for Lua versions above 5.2](https://github.com/mpeterv/markdown/issues/5).
Perhaps it's best if we drop it in favour of a more actively maintained package (like [cmark](https://luarocks.org/modules/jgm/cmark))?

@adamcstephens you mentioned in #547965 that it depends on this PR. How so? I can't see how pinnacle depends on `luaPackages.markdown` and I can't find any Lua packages apart from ldoc and std-normalize that depend on it.

Of course I'm fine with merging this if doing so unblocks something.
But perhaps we should add a comment that the package is unmaintained in case someone runs into runtime issues.

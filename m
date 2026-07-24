From: "untio11" <untio11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pulumi: 3.192.0 -> 3.253.0
Date: Fri, 24 Jul 2026 15:27:12 +0000
Message-ID: <536699.c5071523950@nixpkgs.nixlore.dev>
In-Reply-To: <536699@nixpkgs.nixlore.dev>
References: <536699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536699#issuecomment-5071523950
X-GitHub-Login: untio11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> BTW @untio11, would you like me to help co-maintain pulumi and its Python support? I'm using it anyhow in my own infrastructure and I'm setting it up at [our local hackerspace](https://realraum.at).

Yeah that would be awesome! I'm really glad you took a look at my PR and contributed to it and I'll gladly do the same if you open any pulumi-related PR's in the future. Feel free to @ me in such a case.

Will you add yourself as a maintainer on the packages? If so, feel free to do so in this PR.

This Monday I'll have time to take a closer look at #394166 to see if I can split it up in smaller chunks. 

Edit: I'm thinking of migrating just a single plugin like `pulumi-random` to the suggested `buildGoModule` approach, without removing `mk-pulumi-pkg` yet. That way we can see how that works and keep the PR/review focused. If that works out, we can migrate the other plugins with some confidence.

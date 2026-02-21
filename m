From: "aMOPel" <aMOPel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] fetchDenoDeps: init
Date: Sat, 21 Feb 2026 00:07:55 +0000
Message-ID: <453904.c3937719544@nixpkgs.nixlore.dev>
In-Reply-To: <453904@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904#issuecomment-3937719544
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would love to review but not my area of expertise

That's the thing. To review this you need expertise with writing build helpers for nixpkgs (which turned out to be its own subdomain) and you need expertise with deno's package management. 

Also you need to know deno/typescript (since I wrote the fetcher with those) and I imagine most people in this community are primarily using rust and are not crazy about JavaScript. 

I doubt there is a person in this community that already brings all that. So I wrote a lot of documentation about deno's package managent and all it's quirks and I also wrote documentation about the architecture of the build helper and the reasoning behind it. I even wrote extensive spec tests for the fetcher. 

But somebody has yet to come along that is willing to put in the elbow grease to learn all that domain specific knowledge.

From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Wed, 11 Mar 2026 05:18:32 +0000
Message-ID: <494583.c4036514937@nixpkgs.nixlore.dev>
In-Reply-To: <494583@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#issuecomment-4036514937
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By the way, it looks like your builder is taking a very long time to build it.

Teeny tiny 2c 4g machine, and thanks to prioritisation it's been rebuilding Lix like six times or so.
Apologies for that ^^"


> Yeah, looking at the CMake code, it looks like disabling UADK might be the easiest option here, but I don't know what kind of problems can arise.

The builds went through just fine though, so I'll push (incl. a rebase) in a second.
To be honest I was expecting some sort of failure, which is why I didn't push right away.

> Ideally, there would be a way to provide a preexisting path for the UADK source, but it doesn't look like there is one...

That's one of the confusing bits here, the *ceph/ceph* repo has a bazillion submodules, but that one isn't for whatever reason it seems (didn't check tho), and it's also not part of the tarball from which all of this is built which raises some questions to which I have no satisfying answer :/

From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/manual: init example packaging guide
Date: Fri, 03 Jul 2026 10:28:56 +0000
Message-ID: <537480.c4875247856@nixpkgs.nixlore.dev>
In-Reply-To: <537480@nixpkgs.nixlore.dev>
References: <537480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537480#issuecomment-4875247856
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     * Complaints that the unpinned reference produces confusion when things start shifting around

The pinning should obviously be linked later. Though there needs to be a beginner friendly guide on that topic first.
I'm planning to add those as well.

>     * People ignoring the guide and using flakes, continuing to complain that they're not stable for dumb reasons and that documentation sucks and upstream doesn't know what users want

Flakes should be documented. The nixpkgs manual cannot ignore flakes. There is a big ecosystem around it. Though i personally don't agree on a lot of design decisions. Resolving user questions should be the bigger goal.
We urgently need to write down how to use and operate them. Educate people how to use flakes right: https://jade.fyi/blog/flakes-arent-real/ (one thing i have in mind) 

@lf- claims

> Nix continues to gather a reputation for bad documentation, in part because the official documentation for nixpkgs and NixOS is de facto not allowed to talk about flakes, as a policy. 

If that is true we need to change it

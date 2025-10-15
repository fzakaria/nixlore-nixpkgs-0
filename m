From: "MayNiklas" <MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papermc: add versions
Date: Wed, 15 Oct 2025 15:22:08 +0000
Message-ID: <450373.c3407000244@nixpkgs.nixlore.dev>
In-Reply-To: <450373@nixpkgs.nixlore.dev>
References: <450373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450373#issuecomment-3407000244
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @MayNiklas, what do you think?

I was the maintainer that introduced the current json format to papermc, to allow for multiple versions being in Nixpkgs.
My idea back than was, that people usually want to upgrade their servers intentionally. Having only the latest version in Nixpkgs had unwanted effects for people not being aware.

But I'm unsure about where to draw the line with older versions.
PaperMC has a lot of versions, especially when including minor versions.
I think, it makes sense to add newly released versions, without removing versions already in Nixpkgs.
But even with that: in the long term, we should think about only supporting versions that still receive security updates.

Each additional package in Nixpkgs increases the resources needed for each evaluation.
Overlays and custom packages already allow people, to have the versions they want on their system.
A version does not need to be in Nixpkgs for people to deploy it on their systems.

Adding a lot of older versions being 10 years old?
I'm unsure if I would support such a decision.
It feels a bit too much, adding all those versions.
I'm unsure, if there is much of an demand for it.

According to https://bstats.org/global/bukkit#minecraftVersion, the percentage of servers on versions older than 1.20 is very small.

What do you think would be the most important versions and why?
Maybe we could focus on the few versions, providing a real advantage?

Outside of 1.7.10, which versions do you run?

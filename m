From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-26.05] zensical: 0.0.43 -> 0.0.51
Date: Sat, 01 Aug 2026 08:39:13 +0000
Message-ID: <546393.c5150656437@nixpkgs.nixlore.dev>
In-Reply-To: <546393@nixpkgs.nixlore.dev>
References: <546393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546393#issuecomment-5150656437
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fact that this updates Zensical is obvious; that's not what I'm asking about.

"There is a newer version" alone is not sufficient reason for a backport. If we backported every update as a general policy, the stable branch would be equal to unstable.

What I want to know is what these updates are; *why* it's necessary for stable users to have them before the next release. Basically what I want to assess is how likely it is for this to break someone's [spacebar heater](https://xkcd.com/1172/) and whether there are specific benefits that might outweigh that possibility.

If this caused significant user-visible changes in intended behaviour, that'd be a good sign that we shouldn't backport.

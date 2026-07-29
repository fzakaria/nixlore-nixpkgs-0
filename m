From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moonshine: 0.13.5 -> 0.15.0
Date: Wed, 29 Jul 2026 19:33:31 +0000
Message-ID: <546531.c5122615384@nixpkgs.nixlore.dev>
In-Reply-To: <546531@nixpkgs.nixlore.dev>
References: <546531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546531#issuecomment-5122615384
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah, I didn't notice the context of the original review.
> 
> My personal opinion is that maintainers should at minimum test package binaries before submitting updates, which hasn't happened here. Adding new maintainers just so PRs land a day earlier doesn't seem very effective (especially if it comes at the cost of not testing anything).
> 
> As you mention I don't think there are strictly documented requirements for becoming a maintainer, but since I'm not yet familiar with the soft conventions around nixpkgs maintainership I'll defer to my intuition there. My review doesn't block things though, so if other people are happy to add you to the list I don't mind.

I did build and run it locally when I opened the PR, but this time I tested game discovery and streaming as well. I avoid ticking the "Tested basic functionality" checkbox when it's unclear what the extent of "basic functionality" is.

`maintainers/README.md` encourages people who care about a package to assign themselves, no bar of prior work, and there's a documented process for dropping maintainers who go unresponsive. Being listed lets me use nixpkgs-merge-bot on the package, which is more the point than review latency.

Most of my commits on packages I maintain aren't just bumps anyway, and 0.14.1 isn't one either, see the PR body re: polkit. I'm happy to gate it if you'd rather.

If you don't have comments on the patch itself, could you dismiss the review? Requested changes tend to stop committers from picking a PR up even when the reviewer isn't the one merging.

Separately, at some point we should open an issue upstream about dropping their `nix/package.nix`. There's a fair amount of extraneous config in it that we already handle correctly here.

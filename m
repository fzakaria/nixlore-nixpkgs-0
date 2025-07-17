From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] .github/PULL_REQUEST_TEMPLATE: shorten
Date: Thu, 17 Jul 2025 21:14:03 +0000
Message-ID: <425831.c3085490017@nixpkgs.nixlore.dev>
In-Reply-To: <425831@nixpkgs.nixlore.dev>
References: <425831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425831#issuecomment-3085490017
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The goal of this PR is to shorten the template and make it easier to fill out. Removing the footer from the template helps achieve that goal.
> 
> [This thread](https://github.com/NixOS/nixpkgs/pull/425831#discussion_r2213787673) says the link definitions at the bottom are easily readable, but you claim the footer was too noisy? Humans are great at distinguishing signals from noise, I don't think that footer makes the checklist any more daunting for contributors. Dropping the massive comment above the footer however is great

I definitely agree that a footer is not a significant issue; unlikely a header for example which must be scrolled past.

I'd still prefer not to have it in the template if there are alternative ways to include it in the PR (assuming we want it at all), but at this point I agree it is a controversy that is blocking this PR unnecessarily.

Removing it and/or moving it to GHA can be done separately 👍

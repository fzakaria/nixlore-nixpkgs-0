From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] glibc: 2.42 -> 2.43
Date: Thu, 26 Mar 2026 16:09:21 +0000
Message-ID: <502924.c4136273829@nixpkgs.nixlore.dev>
In-Reply-To: <502924@nixpkgs.nixlore.dev>
References: <502924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502924#issuecomment-4136273829
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I had hoped that by requesting your review -- which you can see I requested as the very first step -- I would do so. What's your preferred method of contact? Happy to oblige. As a first-time glibc package bumper, I know I'm likely to need some guidance.

I assume there's a difference in when you started doing this vs. when you opened the PR given the amount of fixes you already had, no?

Btw just thought I might drop it here, we're considering to delay anyways so I'd really like to schedule the following security-update first: https://github.com/NixOS/nixpkgs/pull/503779

> There is, as always, a bit of a chicken and egg situation -- the sooner a distro uses glibc, the sooner the repo authors start getting PRs and such.

This is always a slippery slope IMHO: whenever there are some notable changes in the actual API, fixing the critical mass of all regressions will take a while. That being said, I'm sure a lot of projects welcome these kinds of fixes ;-)

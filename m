From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drupal: 11.2.7 -> 11.2.8
Date: Mon, 22 Dec 2025 13:16:00 +0000
Message-ID: <473115.c3682058311@nixpkgs.nixlore.dev>
In-Reply-To: <473115@nixpkgs.nixlore.dev>
References: <473115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473115#issuecomment-3682058311
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hello,
> 
> Thanks for the update.
> 
> Question: why not target `master` branch ?

Two reasons-- the master branch is already ahead of this release, so if I pulled against master, we'd be downgrading the package, which isn't necessary.

The other issue is that the master branch never had a commit for this release. I was having issues with the auto upgrade bot targeting beta releases at around that same time, so the first commit that we were able to get merged in after that work jumped over this release.

I think it makes sense for stable to follow the latest secure release and for master to follow the bleeding edge release since that's a pattern you find elsewhere in the Drupal development ecosystem. So, ultimately, that's what I'm trying to set up here.

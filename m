From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cgit: serve assets below `...nginx.location`
Date: Tue, 02 Jun 2026 01:47:53 +0000
Message-ID: <526873.r4405697669@nixpkgs.nixlore.dev>
In-Reply-To: <526873@nixpkgs.nixlore.dev>
References: <526873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526873#pullrequestreview-4405697669
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I've left a few comments after a cursory glance.

One of my major concerns is that this might break configurations running *cgit* either behind an extra layer of reverse proxying or with additional settings on the location (as would be likely when using *Anubis* for instance).
It doesn't break my configuration but only because I was very particular about how I set up the thing using a UDS.
So this should probably get some release notes for 26.11.

Don't treat this as a full review please, I just happened to look at the two or three things I know will be affected in my configuration.

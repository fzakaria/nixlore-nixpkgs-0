From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nss_latest: 3.134 -> 3.135
Date: Wed, 09 Dec 2026 19:15:58 +0000
Message-ID: <599700.c7562850687@nixpkgs.nixlore.dev>
In-Reply-To: <599700@nixpkgs.nixlore.dev>
References: <599700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599700#issuecomment-7562850687
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know `nss_latest` just got an update, but please note that this is blocking `firefox-devedition` from being updated. I've built and tested `firefox` 162 from #599384 with this (on x86_64 only, though), and `firefox-devedition` 163 works as well — just waiting for this to get a review in order to submit that PR.

Other things I've checked:
* `nss` is unchanged, fetches from cache.
* file listings in both `out` and `dev` are unchanged between `nss_latest` 3.134 and 3.135.

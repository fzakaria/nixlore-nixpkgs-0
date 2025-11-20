From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git.hq.sig7.se blocks connections due to overly strict rate limits
Date: Thu, 20 Nov 2025 10:39:08 +0000
Message-ID: <463147.c3557199963@nixpkgs.nixlore.dev>
In-Reply-To: <463147@nixpkgs.nixlore.dev>
References: <463147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463147#issuecomment-3557199963
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther

> Alternatively, they'll just need to allow GitHub Actions again - if you point them at this explanation and let them know that the requests from GHA are only happening during an update and everything after will be pulled from our cache, maybe that works for them.

Did you mean GHA, or hydra?
Because GHA, as shown in [this log from upstream](https://git.hq.sig7.se/github-actions-checkout.txt), seems to check out way more than what you describe.
Of course that might very well be from other distros and projects, but that doesn't change anything from upstreams pov.

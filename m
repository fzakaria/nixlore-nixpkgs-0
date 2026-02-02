From: "gmacon" <gmacon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcptrace: drop
Date: Mon, 02 Feb 2026 01:13:44 +0000
Message-ID: <486092.r3736945566@nixpkgs.nixlore.dev>
In-Reply-To: <486092@nixpkgs.nixlore.dev>
References: <486092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486092#pullrequestreview-3736945566
X-GitHub-Login: gmacon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Addressing the various points

* It looks like it's building on Hydra... (at any rate, it's available from cache.nixos.org). What makes you think the build is broken?
* There haven't been any updates since 2004, but I've been using it successfully for many years at this point. I think it might be "done" in the sense that no updates are needed.
* The domain registration having lapsed is definitely a problem, though.
* I don't think this was ever the official repository. AFAIK, there was no public repository, just releases on tcptrace[dot]org.

Though I'm still using tcptrace, I have no objection to dropping it from nixpkgs; I can pull this derivation into my local repository instead.

Reviewed-by: gmacon <gmacon@users.noreply.github.com>

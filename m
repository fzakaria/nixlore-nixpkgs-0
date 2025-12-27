From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiosendspin: 1.1.4 -> 1.1.5
Date: Sat, 27 Dec 2025 15:55:31 +0000
Message-ID: <474542.r3614359471@nixpkgs.nixlore.dev>
In-Reply-To: <474542@nixpkgs.nixlore.dev>
References: <474542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474542#pullrequestreview-3614359471
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I was a bit confused at first why `pkgs.music-assistant`'s store path didn't change. But then I remembered that `aiosendspin` is currently opt-in in our `music-assistant` packaging.

Anyhow, upstream diff and your diff both look good. I also tested this on my `music-assistant`  deployment for good measure.

Thanks!

Reviewed-by: emilylange <emilylange@users.noreply.github.com>

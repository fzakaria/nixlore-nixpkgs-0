From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsUnfree: init
Date: Mon, 29 Sep 2025 15:34:47 +0000
Message-ID: <435082.c3347692922@nixpkgs.nixlore.dev>
In-Reply-To: <435082@nixpkgs.nixlore.dev>
References: <435082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435082#issuecomment-3347692922
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm uneasy about doing anything that makes interacting with `allowUnfree` (as opposed to `allowUnfreePredicate`) easier to use.  `allowUnfree` is pretty dangerous, because it means you have no insight into which licenses apply to the software you use, and even if you think you've checked them, they could have changed since you last looked.  (For free software this isn't so much of a problem because there's a maximal set of acceptable restrictions, so as long as you're compliant with that the individual licenses don't matter so much.)

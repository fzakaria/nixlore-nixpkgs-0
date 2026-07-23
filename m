From: "benjajaja" <benjajaja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mdfried: 0.15.0 -> 0.22.4 [backport to 26.05]
Date: Thu, 23 Jul 2026 18:17:56 +0000
Message-ID: <538634.c5061851368@nixpkgs.nixlore.dev>
In-Reply-To: <538634@nixpkgs.nixlore.dev>
References: <538634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538634#issuecomment-5061851368
X-GitHub-Login: benjajaja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey @benjajaja, thanks for working on this. Please note our AI/automation policy. I don't believe the trailer is required in this specific case, but I also note it's absence in #538631.
> 
> You might also be interested to know that, as the maintainer of the package, you're able to apply the backport tag to any PR (including ones already merged). If it succeeds automatically then you will be able to self-merge, and you might be able to avoid waiting for a review here entirely by going through each in sequence :)

Thank you! That PR was an accident, when claude decided to make a PR instead of just pushing to my branch :sweat_smile: 

I will try that backport tag, very cool!

> [changelog](https://github.com/benjajaja/mdfried/blob/v0.20.3/CHANGELOG.md) lists some stuff as removed, is it really fit for a backport to a stable release?

Yes, only thing removed is some debug log argument, was actually replaced by something simpler.

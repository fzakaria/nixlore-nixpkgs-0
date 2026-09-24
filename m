From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release=26.05] nextcloud-client: 4.0.8 -> 34.0.3
Date: Thu, 24 Sep 2026 13:50:01 +0000
Message-ID: <564933.c5815394404@nixpkgs.nixlore.dev>
In-Reply-To: <564933@nixpkgs.nixlore.dev>
References: <564933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564933#issuecomment-5815394404
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not arguing against, trying to understand:

Based on https://help.nextcloud.com/t/why-are-there-new-4-0-x-releases-still-being-released/243697/9 it looks like 4 is still valid and getting updates. Should we really change from 4->33 (which sounds like it's essentially 5) in 26.05?

--addendum--

I'm never really clear on what should be backported (just security/things that break like Spotify?) vs what should only go into master. LMK what you think/know so that I can better understand.

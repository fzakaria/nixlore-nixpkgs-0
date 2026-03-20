From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [Backport release-25.11] jackett: 0.22.2390 -> 0.24.1066
Date: Fri, 20 Mar 2026 16:17:31 +0000
Message-ID: <478956.c4099348123@nixpkgs.nixlore.dev>
In-Reply-To: <478956@nixpkgs.nixlore.dev>
References: <478956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478956#issuecomment-4099348123
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@phanirithvij I may have been hasty in closing this. It was a judgement call.

For discussion's sake, is this still true that:
> they use jackett via pkgsUnstable not live on nixos unstable fully. (speaking from [this](https://github.com/search?q=language%3ANix+jackett+-is%3Afork&type=code))

And yes, we backport services and service clients "such as `spotify`, `steam`, and `discord`" when the service API changes. Those are big, widely used clients with substantial QA.

My big concern is how can we tell that this change is backwards compatible, is well-tested, tracks an API change of the torrent service, etc.? With no changelog or release notes, and only nightly builds to go by, how can we assure these things?

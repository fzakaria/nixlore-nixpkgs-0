From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/ncps: Add support for S3, PostgreSQL and Redis
Date: Wed, 31 Dec 2025 14:50:50 +0000
Message-ID: <475423.r3620975581@nixpkgs.nixlore.dev>
In-Reply-To: <475423@nixpkgs.nixlore.dev>
References: <475423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475423#pullrequestreview-3620975581
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great job, this module has many options that interact in non trivial way, also the test you added is not trivial.
I've tried running it and it works (does `nixpkgs-review` or the CI here on GitHub already runs it?).

Also I'm not convinced by the commits names starting with `nixos/tests`, I think you meant `nixos/<testName>` or `nixos/<moduleName>`, probably a typo. Also in the one saying `myself as a maintainer` probably using the third person would be better.

I see you added me as maintainer, obviously I don't have your understanding on the project but I'll do my best in case of bugs if by any chance you were unavailable.

I left a few comments, most of them aren't very important, just suggestions/ideas or things that you may have missed.

By the way happy new year!

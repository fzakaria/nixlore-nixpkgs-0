From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freeimage: drop
Date: Wed, 29 Oct 2025 07:12:05 +0000
Message-ID: <454867.c3460134654@nixpkgs.nixlore.dev>
In-Reply-To: <454867@nixpkgs.nixlore.dev>
References: <454867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454867#issuecomment-3460134654
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @LeSuisse looked at the available forks and IIRC concluded that not even the most maintained of them had actually fixed even the known CVEs. Image processing libraries are vulnerability magnets, it’s very unlikely we’d want to re‐add this one.

Thanks for looking into this, I share your concerns.

At this point, I see 2 likely outcomes for these forks:
- Best-case: they are abandoned after a short period.
- Worst-case: another maintainer ends up being burn-out.

As downstream consumers, it’s also difficult for us to assess these projects from a "supply chain" security perspective. It is relatively easy to fix some of these vulns and introduce new ones (voluntarily or not) at the same time.

From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: support nonstandard SDK versions
Date: Tue, 23 Dec 2025 21:43:03 +0000
Message-ID: <473517.c3688041578@nixpkgs.nixlore.dev>
In-Reply-To: <473517@nixpkgs.nixlore.dev>
References: <473517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473517#issuecomment-3688041578
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did a little more research, we can expect to see 4 of these updates per year, since this is the naming convention that Google is using for their quarterly updates.

I think this is probably good enough for that. If you pick latest, you always get the very latest. If you pick a range, it rounds which is easier on the Gradle config but may not result in all features being available that release.
